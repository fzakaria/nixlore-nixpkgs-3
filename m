From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] weechatScripts.weechat-matrix: init at unstable-2019-11-10
Date: Sun, 17 Nov 2019 07:04:49 +0000
Message-ID: <73460.rc347120814@nixpkgs.nixlore.dev>
In-Reply-To: <73460.patch.8efa73b8cc21@nixpkgs.nixlore.dev>
References: <73460@nixpkgs.nixlore.dev> <73460.patch.8efa73b8cc21@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73460#discussion_r347120814
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/irc/weechat/scripts/default.nix b/pkgs/applications/networking/irc/weechat/scripts/default.nix
> @@ -1,10 +1,12 @@
> -{ callPackage, luaPackages }:
> +{ callPackage, luaPackages, python3Packages }:

this should probably be `python` and in all-packages this should be passed `python = python3;` then use `python.pkgs.callPackage`; but I don't feel strongly enough about that to require a change.
