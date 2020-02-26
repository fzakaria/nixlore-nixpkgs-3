From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos-containers: fix atomic restart
Date: Wed, 26 Feb 2020 21:42:04 +0000
Message-ID: <80169.rc384783752@nixpkgs.nixlore.dev>
In-Reply-To: <80169.rc384766881@nixpkgs.nixlore.dev>
References: <80169@nixpkgs.nixlore.dev> <80169.rc384766881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80169#discussion_r384783752
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/virtualization/nixos-container/nixos-container.pl b/pkgs/tools/virtualization/nixos-container/nixos-container.pl
> @@ -272,6 +273,7 @@ sub isContainerRunning {
>  
>  sub terminateContainer {
>      my $leader = getLeader;
> +    system("systemctl", "stop", "--no-block", "container\@$containerName");
>      system("machinectl", "terminate", $containerName) == 0

this is consequence of removing `--keep-unit`, I haven't found a better way to stop unit with machine.

`machinectl stop` does stop unit fine. It is because machine exits with normal result. But when it runs `terminate`, it exits with failure result, and systemd restarts unit due to `Restart=on-failure` policy.
