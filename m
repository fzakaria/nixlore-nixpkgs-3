From: "nyanloutre" <nyanloutre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] betaflight-configurator: init at 10.5.1
Date: Thu, 30 May 2019 11:47:14 +0000
Message-ID: <53013.rc288958970@nixpkgs.nixlore.dev>
In-Reply-To: <53013.patch.fd121cdd8806@nixpkgs.nixlore.dev>
References: <53013@nixpkgs.nixlore.dev> <53013.patch.fd121cdd8806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53013#discussion_r288958970
X-GitHub-Login: nyanloutre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/robotics/betaflight-configurator/default.nix b/pkgs/applications/science/robotics/betaflight-configurator/default.nix
> @@ -0,0 +1,53 @@
> [...]
> +  name = "${strippedName}-${version}";
> +  version = "10.5.1";
> +  src = fetchurl {
> +    url = "https://github.com/betaflight/betaflight-configurator/releases/download/${version}/${strippedName}_${version}_linux64.zip";
> +    sha256 = "1l4blqgaqfrnydk05q6pwdqdhcly2f8nwzrv0749cqmfiinh8ygc";
> +  };
> +
> +  buildInputs = [ unzip ];

```suggestion
  nativeBuildInputs = [ wrapGAppsHook ];
  
  buildInputs = [ unzip gsettings-desktop-schemas gtk3 ];
```
