From: "nyanloutre" <nyanloutre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] betaflight-configurator: init at 10.5.1
Date: Tue, 16 Apr 2019 21:38:05 +0000
Message-ID: <53013.rc276003247@nixpkgs.nixlore.dev>
In-Reply-To: <53013.patch.fd121cdd8806@nixpkgs.nixlore.dev>
References: <53013@nixpkgs.nixlore.dev> <53013.patch.fd121cdd8806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53013#discussion_r276003247
X-GitHub-Login: nyanloutre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/robotics/betaflight-configurator/default.nix b/pkgs/applications/science/robotics/betaflight-configurator/default.nix
> @@ -0,0 +1,53 @@
> [...]
> +  };
> +in
> +stdenv.mkDerivation rec {
> +  name = "${strippedName}-${version}";
> +  version = "10.5.1";
> +  src = fetchurl {
> +    url = "https://github.com/betaflight/betaflight-configurator/releases/download/${version}/${strippedName}_${version}_linux64.zip";
> +    sha256 = "1wwyl0f2lxsznldjlqdk2b2zzrvvz7lj6c06zq6xzcb1rh971y30";

I get mismatched hashes :
```
  wanted: sha256:1wwyl0f2lxsznldjlqdk2b2zzrvvz7lj6c06zq6xzcb1rh971y30
  got:    sha256:1l4blqgaqfrnydk05q6pwdqdhcly2f8nwzrv0749cqmfiinh8ygc
```
solved by the suggested hash : 
```
nix-prefetch-url https://github.com/betaflight/betaflight-configurator/releases/download/10.5.1/betaflight-configurator_10.5.1_linux64.zip 
[86.5 MiB DL]
path is '/nix/store/b21jrpsxxnwm89j6kr736016dnl4bdvl-betaflight-configurator_10.5.1_linux64.zip'
1l4blqgaqfrnydk05q6pwdqdhcly2f8nwzrv0749cqmfiinh8ygc
```
