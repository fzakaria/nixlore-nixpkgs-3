From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/security/pam: install unix_chkpwd wrapper with capabilities instead of setuid
Date: Sun, 20 Dec 2026 11:31:07 +0000
Message-ID: <524904.rc4992724399@nixpkgs.nixlore.dev>
In-Reply-To: <524904.patch.b39ad18ee776@nixpkgs.nixlore.dev>
References: <524904@nixpkgs.nixlore.dev> <524904.patch.b39ad18ee776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524904#discussion_r4992724399
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/pam/pam-unix-chkpwd-self.nix b/nixos/tests/pam/pam-unix-chkpwd-self.nix
> @@ -0,0 +1,148 @@
> [...]
> +    #mutable-userborn = makeTestVM true { systemd.sysusers.enable = true; };
> +    #immutable-userborn = makeTestVM false { systemd.sysusers.enable = true; };
> +  };
> +
> +  testScript = ''
> +    script = "${makeUserTestScript}"
> +    correctPassword = "${correctPassword}"
> +    wrongPassword = "${wrongPassword}"

Just write these below using the Nix string expansion.
