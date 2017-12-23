From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-container: Fix `destroy` terminating before it's done. Fixes #32545
Date: Sat, 23 Dec 2017 17:44:14 +0000
Message-ID: <32992.rc158586275@nixpkgs.nixlore.dev>
In-Reply-To: <32992.rc158586048@nixpkgs.nixlore.dev>
References: <32992@nixpkgs.nixlore.dev> <32992.rc158586048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32992#discussion_r158586275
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

> sleep 0.1 would probably be preferred, as it is less noticeable.

@orivej I agree and I'd also prefer a shorter duration, but as far as I understand [from here](http://perldoc.perl.org/functions/sleep.html), in perl you can't sleep less than 1 second, unless you use the `Time::HiRes` module, which I don't know if it's available here. Improvements welcome.






> This solution is unsafe because leader PID may be freed and reused by an unrelated process while terminateContainer sleeps.

Yes

> machinectl (or systemctl) should be used for querying the status.

@orivej Do you know if there's a UUID or something like that provided by `machinectl`, or do we have to wait based on the name?
