From: "ObserverOfTime" <ObserverOfTime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] betterdiscordctl: init at 1.7.0
Date: Sun, 30 Aug 2020 17:55:00 +0000
Message-ID: <86943.rc479797714@nixpkgs.nixlore.dev>
In-Reply-To: <86943.patch.3e204f058955@nixpkgs.nixlore.dev>
References: <86943@nixpkgs.nixlore.dev> <86943.patch.3e204f058955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86943#discussion_r479797714
X-GitHub-Login: ObserverOfTime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/betterdiscordctl/default.nix b/pkgs/tools/misc/betterdiscordctl/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +    (fetchpatch { # Required till https://github.com/bb010g/betterdiscordctl/pull/67 is merged upstream.
> +      url = "https://github.com/bb010g/betterdiscordctl/pull/67/commits/f1c7170fc2626d9aec4d244977b5a73c401aa1d4.patch";
> +      sha256 = "003zqd9ljb9h674sjwjvvdfs7q4cw0p1ydg3lax132vb4vz9k0zi";
> +    })
> +  ];
> +
> +  preBuild = ''
> +    substituteInPlace betterdiscordctl \

Instead of running 2 commands here you could just do this:

```sh
sed -i 's/^nix=$/&yes/g;s/^DISABLE_UPGRADE=$/&yes' ./betterdiscordctl
```
