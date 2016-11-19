From: "kampfschlaefer" <kampfschlaefer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] containers module: Add tmpfs options
Date: Sat, 19 Nov 2016 17:05:57 +0000
Message-ID: <20557.rc88783126@nixpkgs.nixlore.dev>
In-Reply-To: <20557.patch.b8a0ce848163@nixpkgs.nixlore.dev>
References: <20557@nixpkgs.nixlore.dev> <20557.patch.b8a0ce848163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20557#discussion_r88783126
X-GitHub-Login: kampfschlaefer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/containers-tmpfs.nix b/nixos/tests/containers-tmpfs.nix
> @@ -0,0 +1,45 @@
> [...]
> +      $machine->waitForUnit("default.target");
> +      $machine->succeed("nixos-container list") =~ /webserver/ or die;
> +
> +      # Start the webserver container.
> +      $machine->succeed("nixos-container status webserver") =~ /up/ or die;
> +
> +      # Verify that /var is mounted as a tmpfs
> +      $machine->succeed("nixos-container run webserver -- systemctl status var.mount --no-pager 2>/dev/null") =~ /What: tmpfs/ or die;

Here you could extend the test to check that files placed in var in the container are not visible outside the container and the other way round (visible on the host but not in the container).
