From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] stdenv-setup: fix substituteAll with set -eu
Date: Fri, 01 Sep 2017 01:40:44 +0000
Message-ID: <28799.rc136484449@nixpkgs.nixlore.dev>
In-Reply-To: <28799.rc136471171@nixpkgs.nixlore.dev>
References: <28799@nixpkgs.nixlore.dev> <28799.rc136471171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28799#discussion_r136484449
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

I don't care which, I'd just like to have *something* saying what the function is.
