From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lxc: 2.0.4 -> 2.0.6 (security)
Date: Mon, 28 Nov 2016 12:36:38 +0000
Message-ID: <20766.rc89772493@nixpkgs.nixlore.dev>
In-Reply-To: <20766.patch.a8eeef62e62b@nixpkgs.nixlore.dev>
References: <20766@nixpkgs.nixlore.dev> <20766.patch.a8eeef62e62b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20766#discussion_r89772493
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/lxc/default.nix b/pkgs/os-specific/linux/lxc/default.nix
> @@ -57,6 +57,7 @@ stdenv.mkDerivation rec {
>    installFlags = [
>      "localstatedir=\${TMPDIR}"
>      "sysconfdir=\${out}/etc"
> +    "bashcompdir=\${out}/etc/bash_completion.d"

Bash completion files should no longer go to `etc` since these are no configuration files. Instead, `$out/share/bash-completion/completions/lxc` would be the proper place.
