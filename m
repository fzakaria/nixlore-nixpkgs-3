From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-container: Fix `destroy` terminating before it's done. Fixes #32545
Date: Fri, 29 Dec 2017 11:00:40 +0000
Message-ID: <32992.rc159049490@nixpkgs.nixlore.dev>
In-Reply-To: <32992.rc158586048@nixpkgs.nixlore.dev>
References: <32992@nixpkgs.nixlore.dev> <32992.rc158586048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32992#discussion_r159049490
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/virtualization/nixos-container/nixos-container.pl b/pkgs/tools/virtualization/nixos-container/nixos-container.pl
> @@ -214,29 +214,32 @@ sub writeNixOSConfig {
> [...]
>  }
>  
>  sub terminateContainer {
> +    my $leader = getLeader;
>      system("machinectl", "terminate", $containerName) == 0
>          or die "$0: failed to terminate container\n";
> +    # Wait for the leader process to exit
> +    while ( kill 0, $leader ) { sleep 1 }

I suggest we add a comment to improve reliability, this is an improvement on it's own compared to current implementation.
