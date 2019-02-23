From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] minetime: init at 1.4.12
Date: Sat, 23 Feb 2019 23:59:38 +0000
Message-ID: <56259.rc259597800@nixpkgs.nixlore.dev>
In-Reply-To: <56259.rc259597044@nixpkgs.nixlore.dev>
References: <56259@nixpkgs.nixlore.dev> <56259.rc259597044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56259#discussion_r259597800
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/appimage/default.nix b/pkgs/build-support/appimage/default.nix
> @@ -46,17 +46,16 @@ rec {
>        cd $APPDIR
>        exec ./AppRun "$@"
>      '';
> -  });
> +  } // (builtins.removeAttrs args [ "name" "src" "extraPkgs" ]));

Oh, neat! I think so, no need to maintain two lists and perhaps is clearer re:intent.
