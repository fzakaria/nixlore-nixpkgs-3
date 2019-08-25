From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] machinectl compliant NixOS installation
Date: Sun, 25 Aug 2019 12:51:04 +0000
Message-ID: <67232.rc317396917@nixpkgs.nixlore.dev>
In-Reply-To: <67232.patch.ba37b3c622da@nixpkgs.nixlore.dev>
References: <67232@nixpkgs.nixlore.dev> <67232.patch.ba37b3c622da@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67232#discussion_r317396917
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/installation/installing-nspawn-container.xml b/nixos/doc/manual/installation/installing-nspawn-container.xml
> @@ -0,0 +1,32 @@
> [...]
> +
> + <para>
> +  Installing NixOS into a systemd nspawn container possible if nix is installed
> +  on your system.
> + </para>
> +
> + <para>
> +  Create a NixOS configuration file <filename>/var/lib/machines/my-container/etc/nixos/configuration.nix</filename>.

I would add some explanation for the path:
```
It is important that the container root file system is under <filename>/var/lib/machines</filename>. This is the standard location where <command>machinectl</command> will look for containers. If you choose place the root into another location you need to start the container directly with <command>systemd-nspawn</command>.
```
