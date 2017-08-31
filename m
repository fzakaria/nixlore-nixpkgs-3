From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] stdenv-setup: fix substituteAll with set -eu
Date: Thu, 31 Aug 2017 23:24:06 +0000
Message-ID: <28799.rc136471171@nixpkgs.nixlore.dev>
In-Reply-To: <28799.patch.f4044c1ccc23@nixpkgs.nixlore.dev>
References: <28799@nixpkgs.nixlore.dev> <28799.patch.f4044c1ccc23@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28799#discussion_r136471171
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

You could just hardcode `substitute(): ` too. That is what was there before, IIRC.
