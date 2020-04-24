From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ibus: fix dconf db installation
Date: Fri, 24 Apr 2020 13:40:55 +0000
Message-ID: <85892.rc414584530@nixpkgs.nixlore.dev>
In-Reply-To: <85892.rc414236182@nixpkgs.nixlore.dev>
References: <85892@nixpkgs.nixlore.dev> <85892.rc414236182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85892#discussion_r414584530
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/inputmethods/ibus/default.nix b/pkgs/tools/inputmethods/ibus/default.nix
> @@ -47,6 +48,14 @@ let
>        makeWrapper ${glib.dev}/bin/glib-mkenums $out/bin/glib-mkenums --unset PYTHONPATH
>      '';
>    };
> +  # make-dconf-override-db.sh needs to execute dbus-launch in the sandbox,

Oh, right. I did not notice we were previously replacing the file with a blank script.
