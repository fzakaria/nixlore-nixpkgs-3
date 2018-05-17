From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [RDY] networkmanager: enrich dispatcher PATH
Date: Thu, 17 May 2018 11:57:31 +0000
Message-ID: <39142.rc188931608@nixpkgs.nixlore.dev>
In-Reply-To: <39142.rc188910719@nixpkgs.nixlore.dev>
References: <39142@nixpkgs.nixlore.dev> <39142.rc188910719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39142#discussion_r188931608
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/networkmanager.nix b/nixos/modules/services/networking/networkmanager.nix
> @@ -229,15 +229,19 @@ in {
>              source = mkOption {
>                type = types.path;
>                description = ''
> -                A script.
> +                Path to the hook script. Beware of the networkmanager dispatcher
> +                service PATH (coreutils/iproute are available).

I agree, this is more of my personal preference. I'll try to explain why I think the previous situation was an actual bug. 

When NixOS presents a `types.lines` option, it is still confusing not to have basic commands in default environment, but one can fix this with inline `${package}/bin/executable`.

When NixOS presents a `types.path` option, it looks like that file/script can be used on it's own, and most probably it doesn't contain references to `/nix/store/...` executables, but rather relies on `$PATH`.

NixOS newcomers even think that user's or root's `$PATH` inherits into service's `PATH`, but then spend half a day to fix `hostname: command not found` (happend to me :( for some other NixOS options)

----

Also, second sentence refers to "networkmanager dispatcher service PATH" which is more of implementation detail. When you read NixOS manual, you won't find anywhere that "networkmanager dispatcher service PATH", only in NixOS source code. It is correct to refer to it only If it is abstracted to an option in `networkmanager.*` namespace.
