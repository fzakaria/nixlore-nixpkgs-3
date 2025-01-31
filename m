From: "Pleune" <Pleune@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: enable cgroup accounting
Date: Fri, 31 Jan 2025 21:25:02 +0000
Message-ID: <29095.c2628424564@nixpkgs.nixlore.dev>
In-Reply-To: <29095@nixpkgs.nixlore.dev>
References: <29095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29095#issuecomment-2628424564
X-GitHub-Login: Pleune
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I believe you can set this with:
> 
> ```
> systemd.extraConfig = ''
>   DefaultCPUAccounting=yes
>   DefaultIOAccounting=yes
>   DefaultBlockIOAccounting=yes
>   DefaultMemoryAccounting=yes
>   DefaultTasksAccounting=yes
> '';
> ```
> 
> And maybe also:
> 
> ```
> boot.kernelParams = [ "cgroup_enable=memory" "swapaccount=1" ];
> ```
> 
> (ideas from [here](https://github.com/firehol/netdata/wiki/monitoring-systemd-services))

Adding some up to date information in case google leads someone to this thread...

The kernel params are no longer needed. Accounting is now always enabled. And Nix defaults to enabling the systemd accounting settings as well.
