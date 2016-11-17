From: "vdemeester" <vdemeester@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doctl: 1.3.1 -> 1.5.0
Date: Thu, 17 Nov 2016 22:34:37 +0000
Message-ID: <20459.rc88562648@nixpkgs.nixlore.dev>
In-Reply-To: <20459.rc88557015@nixpkgs.nixlore.dev>
References: <20459@nixpkgs.nixlore.dev> <20459.rc88557015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20459#discussion_r88562648
X-GitHub-Login: vdemeester
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/doctl/default.nix b/pkgs/development/tools/doctl/default.nix
> @@ -2,15 +2,29 @@
> [...]
> +  minor = "5";
> +  patch = "0";
> +  rev = "66f10023539b5e0e27485a34048366ca1133872f";
>    goPackagePath = "github.com/digitalocean/doctl";
>  
> +  excludedPackages = "\\("
> +    + stdenv.lib.concatStringsSep "\\|" ([ "doctl-gen-doc" "install-doctl" "release-doctl" ])
> +    + "\\)";

Yep : 

```
go/src/github.com/digitalocean/doctl/cmd/doctl/doit.go:27:2: cannot find package "github.com/digitalocean/doctl/pkg/runner" in any of:
    /tmp/nix-build-go1.7-doctl-1.5.0.drv-0/go/src/github.com/digitalocean/doctl/cmd/doctl/vendor/github.com/digitalocean/doctl/pkg/runner (vendor tree)
    /nix/store/pcx2qk52bl85jm7lzgg1h84mjwal6pzk-go-1.7.3/share/go/src/github.com/digitalocean/doctl/pkg/runner (from $GOROOT)
    /tmp/nix-build-go1.7-doctl-1.5.0.drv-0/go/src/github.com/digitalocean/doctl/pkg/runner (from $GOPATH)
    /nix/store/0ilclq2kgp4cic92z40aa5lhcs1ad23z-go1.7-govers-20150109-3b5f175/share/go/src/github.com/digitalocean/doctl/pkg/runner
# […]
```
