From: "wariuccio" <wariuccio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/isponsorblocktv: init module
Date: Sun, 08 Nov 2026 19:44:11 +0000
Message-ID: <543034.rc4507546842@nixpkgs.nixlore.dev>
In-Reply-To: <543034.patch.6f4d14e8ded5@nixpkgs.nixlore.dev>
References: <543034@nixpkgs.nixlore.dev> <543034.patch.6f4d14e8ded5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543034#discussion_r4507546842
X-GitHub-Login: wariuccio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261108194411.-eBxi0RERVx9vnp93etBYpb_OMBAfdyOJwtMKDfpzec@z>

> diff --git a/nixos/modules/services/networking/isponsorblocktv.nix b/nixos/modules/services/networking/isponsorblocktv.nix
> @@ -0,0 +1,126 @@
> [...]
> +        DynamicUser = true;
> +        StateDirectory = "isponsorblocktv"; # /var/lib/isponsorblocktv
> +        StateDirectoryMode = "0700";
> +
> +        Restart = "always";
> +        RestartSec = "10s";
> +        StartLimitBurst = 5;
> +        StartLimitIntervalSec = "120s";

I am seeing this in the logs:
```
/etc/systemd/system/isponsorblocktv.service:37: Unknown key 'StartLimitIntervalSec' in section [Service], ignoring.
```
