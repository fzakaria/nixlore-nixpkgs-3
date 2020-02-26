From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos-containers: fix atomic restart
Date: Wed, 26 Feb 2020 21:09:44 +0000
Message-ID: <80169.rc384766881@nixpkgs.nixlore.dev>
In-Reply-To: <80169.patch.39a972848044@nixpkgs.nixlore.dev>
References: <80169@nixpkgs.nixlore.dev> <80169.patch.39a972848044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80169#discussion_r384766881
X-GitHub-Login: flokli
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

Urgh, this feels like a hack. Doesn't `machinectl terminate` by itself make the systemd unit become stopped?
