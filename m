From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/security/pam: install unix_chkpwd wrapper with capabilities instead of setuid
Date: Sun, 20 Dec 2026 11:31:39 +0000
Message-ID: <524904.rc4992726138@nixpkgs.nixlore.dev>
In-Reply-To: <524904.patch.b39ad18ee776@nixpkgs.nixlore.dev>
References: <524904@nixpkgs.nixlore.dev> <524904.patch.b39ad18ee776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524904#discussion_r4992726138
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/pam/pam-unix-chkpwd-ssh.nix b/nixos/tests/pam/pam-unix-chkpwd-ssh.nix
> @@ -19,25 +19,27 @@ let
> [...]
> -      exec $sshbin/ssh -v ${toUser}@localhost ${pkgs.coreutils}/bin/id
> -    '';
> +    eval $("$sshbin"/ssh-agent)
> +    "$sshbin"/ssh-add "$sshcreds"/alice
> +    "$sshbin"/ssh-add -l 1&>2
> +
> +    exec "$sshbin"/ssh -v "$toUser"@localhost "$corebin"/id
> +  '';

Sorry but I don't understand these changes.
