From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] upower: 0.99.10 -> 0.99.11
Date: Sun, 08 Sep 2019 10:15:37 +0000
Message-ID: <68037.rc322001570@nixpkgs.nixlore.dev>
In-Reply-To: <68037.patch.16083defb5af@nixpkgs.nixlore.dev>
References: <68037@nixpkgs.nixlore.dev> <68037.patch.16083defb5af@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68037#discussion_r322001570
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/upower.nix b/nixos/modules/services/hardware/upower.nix
> @@ -49,55 +52,7 @@ in
> [...]
> -            # Privilege escalation
> -            NoNewPrivileges = true;
> -          };
> -      };
> -
> -    system.activationScripts.upower =
> -      ''
> -        mkdir -m 0755 -p /var/lib/upower

How does systemd handle this? I do not see `tmpfiles.d` or ~~hmm, I thought only some directives like [`WorkingDirectory`](https://www.freedesktop.org/software/systemd/man/systemd.exec.html#WorkingDirectory=) were created but now I cannot find docs for even that.~~
