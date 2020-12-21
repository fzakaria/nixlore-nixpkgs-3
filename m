From: "diamondburned" <diamondburned@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] wayfire: init at 0.6.0
Date: Mon, 21 Dec 2020 23:38:52 +0000
Message-ID: <86606.rc546986077@nixpkgs.nixlore.dev>
In-Reply-To: <86606.patch.761cbd9f29c5@nixpkgs.nixlore.dev>
References: <86606@nixpkgs.nixlore.dev> <86606.patch.761cbd9f29c5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86606#discussion_r546986077
X-GitHub-Login: diamondburned
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/wayfire/wcm.nix b/pkgs/applications/window-managers/wayfire/wcm.nix
> @@ -0,0 +1,29 @@
> [...]
> +  pname = "wcm";
> +  version = "0.6.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "WayfireWM";
> +    repo = "wcm";
> +    rev = "v${version}";
> +    sha256 = "1b22gymqfn0c49nf39676q5bj25rxab874iayiq31cmn14r30dyg";

I seem to get a hash mismatch with this:

```
unpacking source archive /build/v0.6.0.tar.gz
hash mismatch in fixed-output derivation '/nix/store/lbyaykpqg15k20v18qvmmzyar7vdd3w6-source':
  wanted: sha256:1b22gymqfn0c49nf39676q5bj25rxab874iayiq31cmn14r30dyg
  got:    sha256:0xdjrmpdwag2d7bhqa2iall0rdsqpzfgix279lp2zy1ldw9gzg1n
```
