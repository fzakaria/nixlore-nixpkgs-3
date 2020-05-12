From: "dasJ" <dasJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd-sandbox: A generic sandboxing module
Date: Tue, 12 May 2020 13:09:43 +0000
Message-ID: <87661.rc423719002@nixpkgs.nixlore.dev>
In-Reply-To: <87661.rc423715399@nixpkgs.nixlore.dev>
References: <87661@nixpkgs.nixlore.dev> <87661.rc423715399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87661#discussion_r423719002
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/systemd-sandbox.nix b/nixos/modules/security/systemd-sandbox.nix
> @@ -0,0 +1,69 @@
> [...]
> +          another value to allow service-specific access.
> +
> +          0 is no confinement at all.
> +          1 is basic sandboxing, probably not breaking anything.
> +          2 is the highest amount of sandboxing this module supports right now.
> +        '';
> +        default = 0;
> +        type = enum [ 0 1 2 ];

Yeah, the reason for the numbers is forward compatibility. As I have seen over the past systemd releases, more confinement options are added over time (for example `ProtectKernelLogs` and `ProtectClock`). Enabling them for all services which have confinement enabled would most likely break some of them. This way, we can add more options (and numeric values) in the future without having to do someting like `[ "unsafe" "basic" "full" "fuller" "fullest" "full2023" "full_newer" ]`

I also thought about setting some of the options by default (like `PrivateTmp` since postgres has its socket in /run now), but I suspect a lot of stuff to break and I cannot test all nixos modules ;) The first that comes to mind is Docker which really needs cgroups, for example.
Also, this affects **ALL** units, including systemd-shipped units like udev and this PR would most likely break all NixOS systems on the unstable channel.
