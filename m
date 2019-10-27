From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] powerline-rs: 0.1.9 -> 0.2.0
Date: Sun, 27 Oct 2019 18:10:32 +0000
Message-ID: <71976.rc339356050@nixpkgs.nixlore.dev>
In-Reply-To: <71976@nixpkgs.nixlore.dev>
References: <71976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71976#discussion_r339356050
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -17254,9 +17254,7 @@ in
>  
>    powerline-go = callPackage ../tools/misc/powerline-go { };
>  
> -  powerline-rs = callPackage ../tools/misc/powerline-rs {
> -    inherit (darwin.apple_sdk.frameworks) Security;
> -  };
> +  powerline-rs = callPackage ../tools/misc/powerline-rs { };

```suggestion
  powerline-rs = callPackage ../tools/misc/powerline-rs { 
      inherit (darwin.apple_sdk.frameworks) Security;
  };
```
and then add it to the buildInputs
