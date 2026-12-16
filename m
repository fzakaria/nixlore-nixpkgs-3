From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc/lua: describe what lua and luaPackages refer to
Date: Wed, 16 Dec 2026 06:58:23 +0000
Message-ID: <601906.c7762131693@nixpkgs.nixlore.dev>
In-Reply-To: <601906@nixpkgs.nixlore.dev>
References: <601906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601906#issuecomment-7762131693
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> That's roughly 155 more jobs per platform, on top of the six Lua sets Hydra already builds. If that sounds ok to you I can open it as a follow-up, and the docs here shrink to a couple of sentences.

I have trouble promoting the `_compat` variant to become the "default" one. Users might start using `math.pow` not realizing it wont work on other platforms using default lua etc. I think we should change this alias even if it's a breaking change. The lua55Packages and lua5_5_compat.pkgs build count should be ~ so the _compat thing doesn't bring us much and removing it makes everything consistent. luaPackages -> lua.pkgs

This being said, if you prefer to keep the variants for now because faster go ahead, you are doing the heavy work. 

The package set is small but I think we could also stop building the lua52/lua53/lua54 package sets, keep building only luajit.pkgs,  lua5_1.pkgs, lua5_5.pkgs , I believe this can be done by removing the recurseIntoAttrs from `lua52Pacakges = recurseIntoAttrs lua5_2.pkgs`, I am not sure they would still appear on the nixos.org search though :s ?
