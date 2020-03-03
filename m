From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mtail: 3.0.0-rc4 -> 3.0.0-rc34
Date: Tue, 03 Mar 2020 10:29:44 +0000
Message-ID: <79356.rc386927823@nixpkgs.nixlore.dev>
In-Reply-To: <79356.patch.0ac00f0d3082@nixpkgs.nixlore.dev>
References: <79356@nixpkgs.nixlore.dev> <79356.patch.0ac00f0d3082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79356#discussion_r386927823
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/monitoring/mtail/default.nix b/pkgs/servers/monitoring/mtail/default.nix
> @@ -1,22 +1,24 @@
> [...]
> -  buildInputs = [ gotools ];
> -  goDeps = ./deps.nix;
> -  patches = [ ./fix-gopath.patch ];
> -  preBuild = "go generate -x ./go/src/github.com/google/mtail/vm/";
> +  modSha256 = "1iipmja3zcmpc5mg9q41p26wrccl9z937y40aqi0cyld7y94lafc";
> +  subPackages = [ "cmd/mtail" ];
>  
> +  preBuild = "go generate -x ./internal/vm/";

I'd use a multiline nix string, for the sake of consistency across Nixpkgs:

```suggestion
  preBuild = ''
    go generate -x ./internal/vm/
  '';
```
