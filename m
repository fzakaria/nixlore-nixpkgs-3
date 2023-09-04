From: "AleXoundOS" <AleXoundOS@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: appimage-run: GLib-GIO-ERROR**: No GSettings schemas are installed on the system
Date: Mon, 04 Sep 2023 00:15:32 +0000
Message-ID: <72282.c1704446463@nixpkgs.nixlore.dev>
In-Reply-To: <72282@nixpkgs.nixlore.dev>
References: <72282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/72282#issuecomment-1704446463
X-GitHub-Login: AleXoundOS
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Small update, because `nix-store -qd` fails for some reason on Nix 2.11.1, but `nix show-derivation` works fine.
```bash
requisites=$(nix-store --query --requisites --quiet --quiet $(readlink -f $(type -p java)))
gsettings_schemas_path=$(echo $requisites | grep -o -E [^[:space:]]*gsettings-desktop-schemas[^[:space:]]*)
gtk_path=$(echo $requisites | grep -o -E [^[:space:]]*gtk\\+3[^[:space:]]*)
eval $(nix-store --print-env $(nix show-derivation $gsettings_schemas_path | tail -n+2 | head -n1 | cut -d\" -f2) | grep "export name")
gsettings_schemas_name=$name
eval $(nix-store --print-env $(nix show-derivation $gtk_path | tail -n+2 | head -n1 | cut -d\" -f2) | grep "export name")
gtk_name=$name
export XDG_DATA_DIRS=$gsettings_schemas_path/share/gsettings-schemas/$gsettings_schemas_name:$gtk_path/share/gsettings-schemas/$gtk_name:$XDG_DATA_DIRS
echo "$XDG_DATA_DIRS"
unset name
unset requisites
unset gsettings_schemas_path
unset gtk_path
unset gsettings_schemas_name
unset gtk_name

java -jar circuit.jar
```
