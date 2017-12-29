From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-container: Fix `destroy` terminating before it's done. Fixes #32545
Date: Fri, 29 Dec 2017 15:32:45 +0000
Message-ID: <32992.rc159073635@nixpkgs.nixlore.dev>
In-Reply-To: <32992.rc158586048@nixpkgs.nixlore.dev>
References: <32992@nixpkgs.nixlore.dev> <32992.rc158586048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32992#discussion_r159073635
X-GitHub-Login: nh2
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

I've filed a separate issue to track the removal of PID based logic, and found that `machinectl show` already provides an `Id` field we could use: https://github.com/NixOS/nixpkgs/issues/33171
