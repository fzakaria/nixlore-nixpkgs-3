From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rainloop: Init at 1.12.1
Date: Thu, 28 Jun 2018 20:34:01 +0000
Message-ID: <42740.rc198976605@nixpkgs.nixlore.dev>
In-Reply-To: <42740.patch.f3a095dbd2c4@nixpkgs.nixlore.dev>
References: <42740@nixpkgs.nixlore.dev> <42740.patch.f3a095dbd2c4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42740#discussion_r198976605
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -1439,6 +1439,13 @@ with pkgs;
> [...]
>    syslogng_incubator = callPackage ../tools/system/syslog-ng-incubator { };
>  
> +  rainloop-community = callPackage ../servers/rainloop {
> +    edition = "community-";
> +    hash = "0hz9pqz398hnflx26nngdfijzmdqmxh4vi568w2974l55hzml1v8";
> +  };
> +
> +  rainloop-standard = callPackage ../servers/rainloop { };

Then this would be become:

```
inherit (callPackages ../servers/rainloop { }) rainloop-community rainloop-standard;
```
