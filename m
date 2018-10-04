From: "teh" <teh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] go_1_11: init at 1.11 and set as default
Date: Thu, 04 Oct 2018 20:33:37 +0000
Message-ID: <45630.rc222817596@nixpkgs.nixlore.dev>
In-Reply-To: <45630.patch.90d3ed009643@nixpkgs.nixlore.dev>
References: <45630@nixpkgs.nixlore.dev> <45630.patch.90d3ed009643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45630#discussion_r222817596
X-GitHub-Login: teh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/go/1.11.nix b/pkgs/development/compilers/go/1.11.nix
> @@ -0,0 +1,194 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "golang";
> +    repo = "go";
> +    rev = "go${version}";
> +    sha256 = "1k18d6rkijlgzn1zw4wphzcv6a6w9hb1msgrsh1102jb18644f2q";
> +  };
> +
> +  GOCACHE = "off";

I'm not sure this is working. The derivation is 1.1GB on my machine, and on closer inspection it seems to be mostly this directory:

```
$ du -hcs /nix/store/vk289i3s3ki84681q8pallmgcmsjg708-go-1.11/share/go/pkg/obj/go-build
673M	/nix/store/vk289i3s3ki84681q8pallmgcmsjg708-go-1.11/share/go/pkg/obj/go-build
673M	total
```

and there is a README: 

```
$ cat /nix/store/vk289i3s3ki84681q8pallmgcmsjg708-go-1.11/share/go/pkg/obj/go-build/README
This directory holds cached build artifacts from the Go build system.
Run "go clean -cache" if the directory is getting too large.
See golang.org to learn more about Go.
```

Do we want that directory as part of our go derivation?
