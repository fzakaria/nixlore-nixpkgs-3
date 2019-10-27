From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildbot: 2.4.1 -> 2.5.0
Date: Sun, 27 Oct 2019 05:44:19 +0000
Message-ID: <72059.rc339325901@nixpkgs.nixlore.dev>
In-Reply-To: <72059.patch.4d39da3f4bad@nixpkgs.nixlore.dev>
References: <72059@nixpkgs.nixlore.dev> <72059.patch.4d39da3f4bad@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72059#discussion_r339325901
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/buildbot/plugins.nix b/pkgs/development/python-modules/buildbot/plugins.nix
> @@ -6,11 +6,13 @@
> [...]
> -      sha256 = "0l4kyxh62y86cw97101gjs42n1sdw1n18cgh6mm337gzjn42nv3x";
> +      pname = "buildbot_www";
> +      inherit version format;
> +      python = "py3";
> +      sha256 = "1wbkkv046h6yb0fnh39ypva4x809dphjwvzv43dpgpnshlya4aws";
>      };
>  
> -    buildInputs = [ buildbot buildbot-pkg mock ];

These should have been `checkInputs`? If yes, we could use `buildbot.overrideAttrs { doCheck = false; checkInputs = []; }`.
