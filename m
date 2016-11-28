From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lxc: 2.0.4 -> 2.0.6 (security)
Date: Mon, 28 Nov 2016 13:07:26 +0000
Message-ID: <20766.rc89776948@nixpkgs.nixlore.dev>
In-Reply-To: <20766.patch.a8eeef62e62b@nixpkgs.nixlore.dev>
References: <20766@nixpkgs.nixlore.dev> <20766.patch.a8eeef62e62b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20766#discussion_r89776948
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/lxc/default.nix b/pkgs/os-specific/linux/lxc/default.nix
> @@ -58,6 +58,7 @@ stdenv.mkDerivation rec {
>      "localstatedir=\${TMPDIR}"
>      "sysconfdir=\${out}/etc"
>      "sysconfigdir=\${out}/etc/default"
> +    "bashcompdir=\${out}/etc/bash_completion.d"

Please put bash completion files into `$out/share/bash-completion/completions`, *not* into `$out/etc/bash_completion.d`.
