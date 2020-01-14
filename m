From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] stdenv: make darwin builds reproducable
Date: Tue, 14 Jan 2020 15:41:45 +0000
Message-ID: <77632.rc366411607@nixpkgs.nixlore.dev>
In-Reply-To: <77632@nixpkgs.nixlore.dev>
References: <77632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77632#discussion_r366411607
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/erlang/R19.nix b/pkgs/development/interpreters/erlang/R19.nix
> @@ -14,6 +14,6 @@ mkDerivation {
>    ];
>  
>    prePatch = ''
> -    substituteInPlace configure.in --replace '`sw_vers -productVersion`' "''${MACOSX_DEPLOYMENT_TARGET:-10.12}"
> +    substituteInPlace configure.in --replace '`sw_vers -productVersion`' "${stdenv.macosVersionMin or ""}"

Isn't MACOSX_DEPLOYMENT_TARGET set in the setup script? I guess moving it here doesn't hurt, but I'm not sure if it makes it any more reproducible.
