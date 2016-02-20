From: "layus" <layus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Enabling persistent user instance systemd
Date: Sat, 20 Feb 2016 23:58:16 +0000
Message-ID: <3702.c186705476@nixpkgs.nixlore.dev>
In-Reply-To: <3702@nixpkgs.nixlore.dev>
References: <3702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/3702#issuecomment-186705476
X-GitHub-Login: layus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There seems to be no option in logind.conf to enable this.
Basically, lingering is enabled in systemd at boot if it finds a file /var/lib/systemd/linger/<username>.

We could use a `system.activationScript.loginctl-linger` script to call `loginctl enable-linger <username>` for each user in the list for which `logind show-user <username>` does not return "Linger=yes".

This would work just like user management in https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/config/users-groups.nix#L504-510, except that that script handles much more cases, and optionally handles the deletion of unspecified users.

To go further, you could too remove lingering for users not in the list, but this requires more work and should depend on some option equivalent to `users.mutableUsers` or you may surprise some users.
