From: "AleXoundOS" <AleXoundOS@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: appimage-run: GLib-GIO-ERROR**: No GSettings schemas are installed on the system
Date: Wed, 14 Jun 2023 12:25:24 +0000
Message-ID: <72282.c1591092683@nixpkgs.nixlore.dev>
In-Reply-To: <72282@nixpkgs.nixlore.dev>
References: <72282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/72282#issuecomment-1591092683
X-GitHub-Login: AleXoundOS
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Vonfry, I had to fix the script, otherwise it didn't work:

```shell
requisites=$(nix-store --query --requisites --quiet --quiet $(readlink -f $(type -p java)))
gsettings_schemas_path=$(echo $requisites | grep -o -E [^[:space:]]*gsettings-desktop-schemas[^[:space:]]*)
gtk_path=$(echo $requisites | grep -o -E [^[:space:]]*gtk\\+3[^[:space:]]*)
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

java -jar circuit.jar
```

_In my case it's a java program, but it doesn't matter (just a different binary name)._

Such script is useful for me for the case, when I'm not going to package a java program, but rather execute it right now on a NixOS machine.
