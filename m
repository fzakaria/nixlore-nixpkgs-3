From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] stdenv-setup: fix substituteAll with set -eu
Date: Thu, 31 Aug 2017 23:28:22 +0000
Message-ID: <28799.rc136471693@nixpkgs.nixlore.dev>
In-Reply-To: <28799.rc136471171@nixpkgs.nixlore.dev>
References: <28799@nixpkgs.nixlore.dev> <28799.rc136471171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28799#discussion_r136471693
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/setup.sh b/pkgs/stdenv/generic/setup.sh
> @@ -497,10 +497,8 @@ substitute() {
>                  shift 2
>                  # check if the used nix attribute name is a valid bash name
>                  if ! [[ "$varName" =~ ^[a-zA-Z_][a-zA-Z0-9_]*$ ]]; then
> -                    echo "${FUNCNAME[0]}(): WARNING: substitution variables should be valid bash names," >&2

I'm not familiar with `FUNCNAME`. Why did you use it https://github.com/NixOS/nixpkgs/commit/5d693c84d2e492080e982bf7429d6e923229d721?
