From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] stdenv-setup: fix substituteAll with set -eu
Date: Fri, 01 Sep 2017 01:41:06 +0000
Message-ID: <28799.rc136484487@nixpkgs.nixlore.dev>
In-Reply-To: <28799.patch.f4044c1ccc23@nixpkgs.nixlore.dev>
References: <28799@nixpkgs.nixlore.dev> <28799.patch.f4044c1ccc23@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28799#discussion_r136484487
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/setup.sh b/pkgs/stdenv/generic/setup.sh
> @@ -497,10 +497,8 @@ substitute() {
>                  shift 2
>                  # check if the used nix attribute name is a valid bash name
>                  if ! [[ "$varName" =~ ^[a-zA-Z_][a-zA-Z0-9_]*$ ]]; then
> -                    echo "${FUNCNAME[0]}(): WARNING: substitution variables should be valid bash names," >&2
> -                    echo "  \"$varName\" isn't and therefore was skipped; it might be caused" >&2
> -                    echo "  by multi-line phases in variables - see #14907 for details." >&2
> -                    continue
> +                    echo "substitution variables must be valid Bash names, \"$varName\" isn't."

The `>&2` should also still be there.
