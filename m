From: "Fuuzetsu" <Fuuzetsu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Refactor Agda build support
Date: Sun, 10 May 2015 00:02:35 +0000
Message-ID: <7769.c100564158@nixpkgs.nixlore.dev>
In-Reply-To: <7769@nixpkgs.nixlore.dev>
References: <7769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7769#issuecomment-100564158
X-GitHub-Login: Fuuzetsu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Then it's fine with me but I'll wait a bit with merging it, I want to give it a spin myself.

If you're interested, there are few more things to do in the meantime. For example in practice I noticed that we should probably be adding the `/share/agda` to entries `AGDA_PACKAGE_PATH`. Another one was that everything in `buildDepends` gets added to this (and the `-i` in wrapper but if we address the previous issue and factor the list out, they'll be using the same paths). This means that if we put for example `texLive` to `buildDepends`, we blindly pass it to `-i` and put it in `AGDA_PACKAGE_PATH`. Two possible solutions would be to either filter out entries where `{foo}/share/agda` doesn't exist or to have a separate field for Agda dependencies. I know that `ghcWithPackages` does (or used to) filter out things which aren't Haskell libraries.

You could also look through the Travis log and see what it's upset about. It seems a library we packaged is now behind some authentication system. If Travis could come up as green for this PR that'd make me feel better.

But if you're not interested in doing that then that's perfectly fine, I don't expect it. Sit tight and I'll merge as soon as I can test.
