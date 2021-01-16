From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS don't use CPUs full potential
Date: Sat, 16 Jan 2021 10:58:56 +0000
Message-ID: <67113.c761544063@nixpkgs.nixlore.dev>
In-Reply-To: <67113@nixpkgs.nixlore.dev>
References: <67113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/67113#issuecomment-761544063
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>This is still reproducible. My plan is to try different kernels and see if it happens there too.

I guess if you do such testing, you might want to also include cpuinfo data, as well as (in case of Intel CPU) try intel_pstate=passive and intel_pstate=no_hwp and maybe intel_pstate=disable

(presumably in each case you make sure that the governor is set to performance)

>Reproducible with:
>
>- NixOS 20.09.2497.4a75ca4a4e7 with linuxPackages_latest (5.9.16)
