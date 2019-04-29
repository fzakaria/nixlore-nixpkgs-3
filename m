From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: Remove usage of isNull
Date: Mon, 29 Apr 2019 11:28:18 +0000
Message-ID: <60406.rc279325061@nixpkgs.nixlore.dev>
In-Reply-To: <60406.patch.786f02f7a456@nixpkgs.nixlore.dev>
References: <60406@nixpkgs.nixlore.dev> <60406.patch.786f02f7a456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60406#discussion_r279325061
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/logging/logcheck.nix b/nixos/modules/services/logging/logcheck.nix
> @@ -227,7 +227,7 @@ in
>      '';
>  
>      services.cron.systemCronJobs =
> -        let withTime = name: {timeArgs, ...}: ! (builtins.isNull timeArgs);
> +        let withTime = name: {timeArgs, ...}: (timeArgs != null);

```suggestion
        let withTime = name: {timeArgs, ...}: timeArgs != null;
```
