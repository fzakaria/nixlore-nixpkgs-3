From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixosTests.ec2: Port tests that depend on common/ec2.nix
Date: Thu, 13 Feb 2020 12:14:15 +0000
Message-ID: <79696.rc378823889@nixpkgs.nixlore.dev>
In-Reply-To: <79696.patch.c32369676ba8@nixpkgs.nixlore.dev>
References: <79696@nixpkgs.nixlore.dev> <79696.patch.c32369676ba8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79696#discussion_r378823889
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/common/ec2.nix b/nixos/tests/common/ec2.nix
> @@ -20,30 +20,44 @@ with pkgs.lib;
> [...]
> -          # to do that.
> -          my $startCommand = "qemu-kvm -m 1024";
> -          $startCommand .= " -device virtio-net-pci,netdev=vlan0";
> -          $startCommand .= " -netdev 'user,id=vlan0,net=169.0.0.0/8,guestfwd=tcp:169.254.169.254:80-cmd:${pkgs.micro-httpd}/bin/micro_httpd ${metaData}'";
> -          $startCommand .= " -drive file=$diskImage,if=virtio,werror=report";
> -          $startCommand .= " \$QEMU_OPTS";
> +        image_dir = os.path.join(
> +            os.environ.get("TMPDIR", tempfile.gettempdir()), "tmp", "vm-state-machine"

do you know why we create new temporary folders here?

I'd expect it to be due workaround leftover files when invoking `nix-build nixos/tests/ec2.nix`, but I'm not sure… Did you check the commit history?

If that's the case, some comment might help.
