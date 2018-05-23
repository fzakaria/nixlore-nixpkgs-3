From: "uri-canva" <uri-canva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bazel: add darwin support
Date: Wed, 23 May 2018 13:37:03 +0000
Message-ID: <40990.rc190248344@nixpkgs.nixlore.dev>
In-Reply-To: <40990@nixpkgs.nixlore.dev>
References: <40990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40990#discussion_r190248344
X-GitHub-Login: uri-canva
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

Nix's `readlink` when running on macOS will output an additional newline. This does not happen with macOS' own `readlink`, or on Linux and NixOS.
