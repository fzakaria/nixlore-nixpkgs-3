From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bazel: add darwin support
Date: Wed, 23 May 2018 17:59:22 +0000
Message-ID: <40990.rc190344359@nixpkgs.nixlore.dev>
In-Reply-To: <40990.rc190248344@nixpkgs.nixlore.dev>
References: <40990@nixpkgs.nixlore.dev> <40990.rc190248344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40990#discussion_r190344359
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/bazel/darwin.patch b/pkgs/development/tools/build-managers/bazel/darwin.patch
> @@ -0,0 +1,44 @@
> [...]
> + function get_realpath() {
> +     local previous="$1"
> +-    local next=$(readlink "${previous}")
> ++    local next=$(readlink "${previous}" | sed -e 's/\n//g')
> +     while [ -n "${next}" ]; do
> +         previous="${next}"
> +-        next=$(readlink "${previous}")
> ++        next=$(readlink "${previous}" | sed -e 's/\n//g')

Yeah, that sounds _very_ weird.
