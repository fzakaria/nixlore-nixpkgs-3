From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Point nix at curl 7.59.0
Date: Mon, 04 Jun 2018 21:43:35 +0000
Message-ID: <41452.c394509582@nixpkgs.nixlore.dev>
In-Reply-To: <41452@nixpkgs.nixlore.dev>
References: <41452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41452#issuecomment-394509582
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

:+1: for 7.59 for now, bit of info-dump on the subject follows:

---------
I've been using 7.59 for a while now for this reason.  The problem is that the threaded resolver (on by default) doesn't have a fd to listen on when resolving (unless using c-ares) so things end up waiting the full timeout.

I believe our usage of curl is unusual-- but AFAIK not incorrect -- which is how we get impacted by this but others don't.

Look at how curl itself leverages the multi API when doing a single "easy" request -- as well as in the various examples-- and among other differences you'll notice they claim one should just sleep 100ms and call again, instead of trusting curl_multi_wait to actually work as we expect it to.  Might be worth asking curl folks to take a look at what we're doing.

Upstream curl has a commit or two that might help (https://github.com/curl/curl/commit/3e0dee065f3a286d5ea85e767d2369a4061c8a55 is relevant and is a similar problem for the "protocol" state) but curl master doesn't fix this for me.

And I haven't debugged this further because Nix+7.60 also seems especially unhappy with our removing of handles from the multi stack when they're possibly already part of an http2 pipeline (I guess?) which has been causing crashing behavior and been what I was focusing on investigating.

(crashes might be due to openssl global context badness when forking, but unsure)

---------

I was kinda hoping someone somewhere would produce a patch/bug report (I've been checking other distributions and the curl mailing list) but maybe Nix is just that special and other software isn't having problems :(.
