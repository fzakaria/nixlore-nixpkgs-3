From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linode-cli: init at 1.4.7
Date: Thu, 23 Feb 2017 09:24:52 +0000
Message-ID: <23080.rc102670310@nixpkgs.nixlore.dev>
In-Reply-To: <23080.patch.61668b036a39@nixpkgs.nixlore.dev>
References: <23080@nixpkgs.nixlore.dev> <23080.patch.61668b036a39@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23080#discussion_r102670310
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/virtualization/linode-cli/default.nix b/pkgs/tools/virtualization/linode-cli/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +  name = "linode-cli-${version}";
> +  version = "1.4.7";
> +
> +  # Has no docs output
> +  outputs = [ "out" ];
> +
> +  # Has no tests
> +  doCheck = false;

The package sill misses dependencies: 

```
Warning: prerequisite JSON 0 not found.
Warning: prerequisite LWP::UserAgent 0 not found.
Warning: prerequisite Mozilla::CA 0 not found.
Warning: prerequisite Try::Tiny 0 not found.
Warning: prerequisite WebService::Linode 0 not found.
```
