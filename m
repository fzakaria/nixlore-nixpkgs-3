From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] guardian-agent: init at 0.7.2-beta
Date: Sat, 06 Jul 2019 22:50:32 +0000
Message-ID: <63898.rc300844261@nixpkgs.nixlore.dev>
In-Reply-To: <63898.patch.a02449824e55@nixpkgs.nixlore.dev>
References: <63898@nixpkgs.nixlore.dev> <63898.patch.a02449824e55@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63898#discussion_r300844261
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/guardian-agent/default.nix b/pkgs/tools/networking/guardian-agent/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +, openssh
> +, autossh
> +, x11_ssh_askpass
> +}:
> +
> +buildGoPackage rec {
> +  pname = "guardian-agent";
> +  version = "0.7.2-beta";

```suggestion
  version = "0.7.2";
```
We shouldn't have `beta` in `version`.
