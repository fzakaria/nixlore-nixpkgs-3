From: "nlewo" <nlewo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rsibreak: init at 0.12.8
Date: Wed, 04 Apr 2018 17:30:01 +0000
Message-ID: <38340.rc179222167@nixpkgs.nixlore.dev>
In-Reply-To: <38340.patch.c656648d7971@nixpkgs.nixlore.dev>
References: <38340@nixpkgs.nixlore.dev> <38340.patch.c656648d7971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38340#discussion_r179222167
X-GitHub-Login: nlewo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/rsibreak/default.nix b/pkgs/applications/misc/rsibreak/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +  name = "rsibreak-${version}${revision}";
> +
> +  src = fetchurl {
> +    url = "https://download.kde.org/stable/${pname}/${version}/${name}.tar.xz";
> +    sha256 = "1qn9xdjx9zzw47jsj7f4nkqmrangfhdgafm2jxm7cm6z6kcvzr28";
> +  };
> +
> +  meta = with lib; {

Could you move this attribute at the end of the derivation?
Otherwise, LGTM
