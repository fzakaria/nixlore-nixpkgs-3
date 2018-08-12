From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] undervolt: init at 0.2.8
Date: Sun, 12 Aug 2018 02:30:35 +0000
Message-ID: <44919.rc209441751@nixpkgs.nixlore.dev>
In-Reply-To: <44919.patch.e3cbeef9a859@nixpkgs.nixlore.dev>
References: <44919@nixpkgs.nixlore.dev> <44919.patch.e3cbeef9a859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44919#discussion_r209441751
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/undervolt/default.nix b/pkgs/os-specific/linux/undervolt/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +    longDescription = ''
> +      Undervolt is a program for undervolting Intel CPUs under Linux. It works in a similar
> +      manner to the Windows program ThrottleStop (i.e, MSR 0x150). You can apply a fixed
> +      voltage offset to one of 5 voltage planes, and override your systems temperature
> +      target (CPU will throttle when this temperature is reached).
> +    '';
> +    license = licenses.gpl2;
> +    platforms = platforms.linux;

While it builds on ARM, I'm pretty sure it won't work as it's for intel hardware. Furthermore, I would be surprised if it did anything for 32-bit processors. Might be better to only target x86_64

```
platforms = [ "x86_64-linux" ];
```
