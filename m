From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/security/pam: install unix_chkpwd wrapper with capabilities instead of setuid
Date: Sun, 20 Dec 2026 11:24:41 +0000
Message-ID: <524904.rc4992698038@nixpkgs.nixlore.dev>
In-Reply-To: <524904.patch.b39ad18ee776@nixpkgs.nixlore.dev>
References: <524904@nixpkgs.nixlore.dev> <524904.patch.b39ad18ee776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524904#discussion_r4992698038
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/pam/pam-unix-chkpwd.nix b/nixos/tests/pam/pam-unix-chkpwd.nix
> @@ -0,0 +1,116 @@
> [...]
> +        mkdir -p $out
> +        ssh-keygen -t ed25519 -N "" -f $out/alice
> +      '';
> +  makeTestScript =
> +    toUser:
> +    pkgs.writeShellScript "pam-unix-chkpwd-test-ssh-to-${toUser}" ''
> +      set -xeuo pipefail
> +      sshbin=${pkgs.openssh}/bin

Using `lib.getExe'` below is more idomatic instead of this not really needed Bash & Nix mixture.
