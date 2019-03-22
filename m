From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] riot-desktop: init at 1.0.4
Date: Fri, 22 Mar 2019 18:19:59 +0000
Message-ID: <57838.rc268287820@nixpkgs.nixlore.dev>
In-Reply-To: <57838.patch.839c988dd0f7@nixpkgs.nixlore.dev>
References: <57838@nixpkgs.nixlore.dev> <57838.patch.839c988dd0f7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57838#discussion_r268287820
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/riot/riot-desktop.nix b/pkgs/applications/networking/instant-messengers/riot/riot-desktop.nix
> @@ -0,0 +1,79 @@
> [...]
> +    owner = "vector-im";
> +    repo = "riot-web";
> +    rev = "v${version}";
> +    sha256 = "152mi81miams5a7l9rd12bnf6wkd1r0lyicgr35r5fq0p6z7a4dk";
> +  };
> +
> +in yarn2nix.mkYarnPackage rec {
> +  name = "riot-desktop";

```suggestion
  pname = "riot-desktop";
```
I'm not familiar with `mkYarnPackage` or if it accepts `pname`.
Currently the derivation name won't have a `version`.
