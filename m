From: "gcp" <gcp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: regression on 17.03: firefox 52 tabs keep on crashing
Date: Wed, 10 May 2017 20:37:20 +0000
Message-ID: <24295.c300605094@nixpkgs.nixlore.dev>
In-Reply-To: <24295@nixpkgs.nixlore.dev>
References: <24295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24295#issuecomment-300605094
X-GitHub-Login: gcp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, that confirms the problem is with the NixOS builds.

The problem is this: https://github.com/taku0/nixpkgs/blob/014d11ea96d8791b004d0627a5ce53398f253ba9/pkgs/applications/networking/browsers/firefox/default.nix#L71

Content Sandboxing for Linux wasn't implemented until Firefox 52, and isn't considered release ready until Firefox 54 (see https://bugzilla.mozilla.org/show_bug.cgi?id=1337162). NixOS broke because it overrides the defaults and enables it on 52.

I would recommend not enabling it until Firefox 54, and if this problem persists there, adding a
security.sandbox.content.syscall_whitelist=302. You might want to report the need for that upstream, because this isn't expected.
