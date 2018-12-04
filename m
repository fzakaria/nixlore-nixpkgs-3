From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] agda: use writeShellScriptbin instead of writeScriptBin
Date: Tue, 04 Dec 2018 23:48:42 +0000
Message-ID: <49918.rc238884279@nixpkgs.nixlore.dev>
In-Reply-To: <49918.patch.3b6de728362b@nixpkgs.nixlore.dev>
References: <49918@nixpkgs.nixlore.dev> <49918.patch.3b6de728362b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49918#discussion_r238884279
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/agda/default.nix b/pkgs/build-support/agda/default.nix
> @@ -77,7 +77,7 @@ let
>          buildInputs = let
>            # Makes a wrapper available to the user. Very useful in
>            # nix-shell where all dependencies are -i'd.
> -          agdaWrapper = writeScriptBin "agda" ''
> +          agdaWrapper = writeShellScriptBin "agda" ''
>              ${self.agdaWithArgs} "$@"

Perhaps it would make sense to put `exec` in the beginning of this line.
