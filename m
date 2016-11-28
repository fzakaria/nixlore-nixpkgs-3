From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lxc: 2.0.4 -> 2.0.6 (security)
Date: Mon, 28 Nov 2016 12:39:31 +0000
Message-ID: <20766.rc89772870@nixpkgs.nixlore.dev>
In-Reply-To: <20766.rc89772493@nixpkgs.nixlore.dev>
References: <20766@nixpkgs.nixlore.dev> <20766.rc89772493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20766#discussion_r89772870
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/lxc/default.nix b/pkgs/os-specific/linux/lxc/default.nix
> @@ -57,6 +57,7 @@ stdenv.mkDerivation rec {
>    installFlags = [
>      "localstatedir=\${TMPDIR}"
>      "sysconfdir=\${out}/etc"
> +    "bashcompdir=\${out}/etc/bash_completion.d"

For future security PRs, please make the minimum change necessary to get it fixed, then a separate PR (or commit) of the improvements
