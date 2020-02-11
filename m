From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] aws-sam-cli: disable telemetry
Date: Tue, 11 Feb 2020 14:00:05 +0000
Message-ID: <79478.rc377650534@nixpkgs.nixlore.dev>
In-Reply-To: <79478.patch.2b4794f941ce@nixpkgs.nixlore.dev>
References: <79478@nixpkgs.nixlore.dev> <79478.patch.2b4794f941ce@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79478#discussion_r377650534
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/aws-sam-cli/default.nix b/pkgs/development/tools/aws-sam-cli/default.nix
> @@ -83,6 +83,11 @@ buildPythonApplication rec {
>      tomlkit
>    ];
>  
> +  postFixup = ''

To make it user-overridable I would add a `enableTelemetry ? false` input and set something like
```suggestion
  postFixup = stdenv.optionalString (!enableTelemetry) ''
```
