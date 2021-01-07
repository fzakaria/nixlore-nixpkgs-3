From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] godot: add mono support
Date: Thu, 07 Jan 2021 03:38:15 +0000
Message-ID: <88006.rc553091515@nixpkgs.nixlore.dev>
In-Reply-To: <88006.patch.a6b1d209b22f@nixpkgs.nixlore.dev>
References: <88006@nixpkgs.nixlore.dev> <88006.patch.a6b1d209b22f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88006#discussion_r553091515
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/godot/generate-mono-deps.sh b/pkgs/development/tools/godot/generate-mono-deps.sh
> @@ -0,0 +1,56 @@
> [...]
> +jq -c '.[]' *.nugets.json | jq -s | jq -M 'unique_by(.sha512)' > nugets.json
> +
> +# Write packages to mono-deps.nix file.
> +cat <<EOF > mono-deps.nix
> +{ fetchurl }:
> +[
> +EOF
> +for package in `jq -r '.[] | @base64' nugets.json`; do

```suggestion
for package in $(jq -r '.[] | @base64' nugets.json); do
```
