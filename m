From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] upower: load config from /etc
Date: Tue, 03 Dec 2019 15:46:10 +0000
Message-ID: <74903.rc353257579@nixpkgs.nixlore.dev>
In-Reply-To: <74903.patch.133f00f42853@nixpkgs.nixlore.dev>
References: <74903@nixpkgs.nixlore.dev> <74903.patch.133f00f42853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74903#discussion_r353257579
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/upower/default.nix b/pkgs/os-specific/linux/upower/default.nix
> @@ -52,12 +52,14 @@ stdenv.mkDerivation {
> [...]
> +    "--sysconfdir=/etc"
>    ];
>  
>    doCheck = false; # fails with "env: './linux/integration-test': No such file or directory"
>  
>    installFlags = [
>      "historydir=$(TMPDIR)/foo"
> +    "sysconfdir=$(out)/etc"

```suggestion
    "sysconfdir=${placeholder "out"}/etc"
```
