From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] xmage: init at 1.4.42V6
Date: Thu, 19 Mar 2020 19:13:34 +0000
Message-ID: <82655.rc395260586@nixpkgs.nixlore.dev>
In-Reply-To: <82655.patch.44acb46a7311@nixpkgs.nixlore.dev>
References: <82655@nixpkgs.nixlore.dev> <82655.patch.44acb46a7311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82655#discussion_r395260586
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/xmage/default.nix b/pkgs/games/xmage/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +  name    = "xmage";
> +  version = "1.4.42V6";
> +
> +  src = fetchurl {
> +    url    = "https://github.com/magefree/mage/releases/download/xmage_1.4.42V6/xmage_${version}.zip";
> +    sha256 = "14s4885ldi0rplqmab5m775plsqmmm0m89j402caiqm2q9mzvkhd";
> +  };
> +

```suggestion

  # since we are just fetching and wrapping, don't have remote jobs execute this
  preferLocalBuild = true;
```
