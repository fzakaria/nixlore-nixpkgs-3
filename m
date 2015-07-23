From: "samuelrivas" <samuelrivas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Update ocaml to 4.02.1
Date: Thu, 23 Jul 2015 19:38:39 +0000
Message-ID: <8931.c124220146@nixpkgs.nixlore.dev>
In-Reply-To: <8931@nixpkgs.nixlore.dev>
References: <8931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8931#issuecomment-124220146
X-GitHub-Login: samuelrivas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nice, should I rebase to keep just the ones that are not merged yet in this PR?

About `ocaml-mode` it is weird, since I don't see it failing in hydra either, but fails consistently on my (Ubuntu) box. I'll take another look.

The last patch is just a consequence of the first one. I don't think is a definitely solution, but it helps knowing what is (allegedly) broken. In theory (since you say some of the packages are probably not broken), those packages would fail currently for anyone trying to install `ocamlPackages_4_02_1.bolt`, for example. Making ocaml 4_02_1 default just makes it more evident. Since you've merged the obvious bug fixes I could as well close this and open a PR per package, since they are not that many.

It is strange they build for you, I'll check with the latest master. I did most of the work on this PR over a somewhat old master, so some things might have been fixed already. The errors I got were first camlp4 not being present, then, after adding it, some CamlP4 modules being missing. I didn't investigate further yet.
