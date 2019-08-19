From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Use upstream units for mdadm
Date: Mon, 19 Aug 2019 07:03:59 +0000
Message-ID: <65376.rc315062622@nixpkgs.nixlore.dev>
In-Reply-To: <65376.rc315009697@nixpkgs.nixlore.dev>
References: <65376@nixpkgs.nixlore.dev> <65376.rc315009697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65376#discussion_r315062622
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/systemd.nix b/nixos/tests/systemd.nix
> @@ -69,5 +77,20 @@ import ./make-test.nix {
> [...]
> +    # Regression test for https://github.com/NixOS/nixpkgs/issues/35268
> +    subtest "file system with x-initrd.mount is not unmounted", sub {
> +      $machine->shutdown;
> +      $machine->waitForUnit('multi-user.target');
> +      # If the file system was unmounted during the shutdown the file system
> +      # has a last mount time, because the file system wasn't checked.
> +      $machine->fail('dumpe2fs /dev/vdb | grep -q "^Last mount time: *n/a"');
> +    };

Thanks!
