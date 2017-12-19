From: "mestaritonttu" <mestaritonttu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [WIP] bugzilla
Date: Tue, 19 Dec 2017 16:01:49 +0000
Message-ID: <21355.c352802617@nixpkgs.nixlore.dev>
In-Reply-To: <21355@nixpkgs.nixlore.dev>
References: <21355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21355#issuecomment-352802617
X-GitHub-Login: mestaritonttu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I talked with Dylan and he is unfortunately too busy to help right now. He did answer the question about creating a vendor bundle. It is done using [Carton](http://search.cpan.org/~miyagawa/Carton-v1.0.28/). Here is how it is used for BMO: https://github.com/mozilla-bteam/bmo-systems/tree/master/bundle/centos6

It is dependent on Perl version so they have these different snapshots:

https://github.com/mozilla-bteam/bmo-systems/blob/master/bundle/centos6/cpanfile.snapshot

https://github.com/mozilla-bteam/bmo-systems/blob/master/bundle/ubuntu14/cpanfile.snapshot

In any case, I think it makes sense to target the upcoming version 6, which will harmonize BMO with upstream. [Here is the plan by Dylan](https://gist.github.com/dylanwh/dc345ac5dcbd71b8109fe6cbc203ad89).

Here is the repo for the Harmony project: https://github.com/bugzilla/harmony
