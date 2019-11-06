From: "Vonfry" <Vonfry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: appimage-run: GLib-GIO-ERROR**: No GSettings schemas are installed on the system
Date: Wed, 06 Nov 2019 08:48:50 +0000
Message-ID: <72282.c550208152@nixpkgs.nixlore.dev>
In-Reply-To: <72282@nixpkgs.nixlore.dev>
References: <72282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/72282#issuecomment-550208152
X-GitHub-Login: Vonfry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@piotr-szegda Could you choose the sync dir? The following script maybe works for you. But I also cannot choose a pCloudDirver, and that dir is empty. I have moved my data from it and use syncthing instead.

```
if [ -f /etc/NIXOS ];then
    requisites=$(nix-store --query --requisites --quiet --quiet $(which appimage-run))
    gsettings_schemas_path=$(echo $requisites | grep gsettings-desktop-schemas | head -n1)
    gtk_path=$(echo $requisites | grep gtk+3 | head -n1)
    eval $(nix-store --print-env $(nix-store -qd $gsettings_schemas_path) | grep "export name")
    gsettings_schemas_name=$name
    eval $(nix-store --print-env $(nix-store -qd $gtk_path) | grep "export name")
    gtk_name=$name
    export XDG_DATA_DIRS=$gsettings_schemas_path/share/gsettings-schemas/$gsettings_schemas_name:$gtk_path/share/gsettings-schemas/$gtk_name:$XDG_DATA_DIRS
    unset name
    unset requisites
    unset gsettings_schemas_path
    unset gtk_path
    unset gsettings_schemas_name
    unset gtk_name
fi
```
