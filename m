From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] autorandr: 855c18b -> 1.1
Date: Thu, 08 Jun 2017 11:14:09 +0000
Message-ID: <26296.rc120861089@nixpkgs.nixlore.dev>
In-Reply-To: <26296.patch.5c9f0d00c381@nixpkgs.nixlore.dev>
References: <26296@nixpkgs.nixlore.dev> <26296.patch.5c9f0d00c381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26296#discussion_r120861089
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/autorandr.nix b/nixos/modules/services/misc/autorandr.nix
> @@ -22,19 +22,9 @@ in {
>  
>      environment.systemPackages = [ pkgs.autorandr ];
>  
> -    # systemd.unitPackages = [ pkgs.autorandr ];
> +    systemd.packages = [ pkgs.autorandr ];

I have enabled the service and it also seems to be trigger:

```
services.autorandr.enable = true;
```

```
Jun 08 12:08:56 turingmachine autorandr[12586]: Failed to load profile 'default': Profile not found (line 1035)
Jun 08 12:08:56 turingmachine autorandr[12586]: Running autorandr as joerg for display :0
Jun 08 12:08:56 turingmachine systemd[1]: Started autorandr execution hook.
```

So the idea would be to make a `default` profile in my user account for autorandr?
