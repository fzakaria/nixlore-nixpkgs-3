From: "n0099" <n0099@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] stdenv/generic: Fix generic builder lints
Date: Tue, 29 Dec 2026 00:44:47 +0000
Message-ID: <147448.rc5080488713@nixpkgs.nixlore.dev>
In-Reply-To: <147448.rc757187819@nixpkgs.nixlore.dev>
References: <147448@nixpkgs.nixlore.dev> <147448.rc757187819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147448#discussion_r5080488713
X-GitHub-Login: n0099
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/builder.sh b/pkgs/stdenv/generic/builder.sh
> @@ -1,10 +1,12 @@
> +set -o errexit -o noclobber -o nounset

Didn't `set -euo pipefail` already set by https://github.com/NixOS/nixpkgs/blame/ab5bb3a4459118210758aa2c0608eae52cb66455/pkgs/stdenv/generic/setup.sh#L4-L5 many years ago?
