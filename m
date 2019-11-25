From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Nixos test containers python port
Date: Mon, 25 Nov 2019 23:59:07 +0000
Message-ID: <74218.rc350483650@nixpkgs.nixlore.dev>
In-Reply-To: <74218.patch.07802f4d204c@nixpkgs.nixlore.dev>
References: <74218@nixpkgs.nixlore.dev> <74218.patch.07802f4d204c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74218#discussion_r350483650
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/containers-ipv4.nix b/nixos/tests/containers-ipv4.nix
> @@ -27,29 +27,28 @@ import ./make-test.nix ({ pkgs, ...} : {
> [...]
>  
> -      # Since "start" returns after the container has reached
> -      # multi-user.target, we should now be able to access it.
> -      my $ip = $machine->succeed("nixos-container show-ip webserver");
> -      chomp $ip;
> -      $machine->succeed("ping -n -c1 $ip");
> -      $machine->succeed("curl --fail http://$ip/ > /dev/null");
> +    with subtest("wait 2s for container to start and network to be up"):

I think we shouldn't overdo with grouping things into subtests. This should really be just a comment. ;-)
