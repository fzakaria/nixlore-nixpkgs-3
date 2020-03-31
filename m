From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qxmledit: init at 0.9.15
Date: Tue, 31 Mar 2020 10:16:36 +0000
Message-ID: <83152.rc400799144@nixpkgs.nixlore.dev>
In-Reply-To: <83152.patch.354508b0c5be@nixpkgs.nixlore.dev>
References: <83152@nixpkgs.nixlore.dev> <83152.patch.354508b0c5be@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83152#discussion_r400799144
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/qxmledit/default.nix b/pkgs/applications/editors/qxmledit/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +  preConfigure = ''
> +export QXMLEDIT_INST_DATA_DIR="$out/share/data"
> +export QXMLEDIT_INST_TRANSLATIONS_DIR="$out/share/i18n"
> +export QXMLEDIT_INST_INCLUDE_DIR="$out/include"
> +export QXMLEDIT_INST_DIR="$out/bin"
> +export QXMLEDIT_INST_LIB_DIR="$out/lib"
> +export QXMLEDIT_INST_DOC_DIR="$doc"
> +'';

A small style suggestion:

```suggestion
    export QXMLEDIT_INST_DATA_DIR="$out/share/data"
    export QXMLEDIT_INST_TRANSLATIONS_DIR="$out/share/i18n"
    export QXMLEDIT_INST_INCLUDE_DIR="$out/include"
    export QXMLEDIT_INST_DIR="$out/bin"
    export QXMLEDIT_INST_LIB_DIR="$out/lib"
    export QXMLEDIT_INST_DOC_DIR="$doc"
  '';
```
