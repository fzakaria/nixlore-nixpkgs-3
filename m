From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] heimer: init at 1.12.0
Date: Fri, 06 Dec 2019 18:58:30 +0000
Message-ID: <75029.rc354982497@nixpkgs.nixlore.dev>
In-Reply-To: <75029.patch.b5f7f21677a2@nixpkgs.nixlore.dev>
References: <75029@nixpkgs.nixlore.dev> <75029.patch.b5f7f21677a2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75029#discussion_r354982497
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/heimer/default.nix b/pkgs/applications/misc/heimer/default.nix
> @@ -0,0 +1,23 @@
> [...]
> +    rev = "refs/tags/${version}";
> +    sha256 = "1gw4w6cvr3vb4zdb1kq8gwmadh2lb0jd0bd2hc7cw2d5kdbjaln7";
> +  };
> +
> +  nativeBuildInputs = [ cmake ];
> +  buildInputs = [ qttools qtbase ];
> +
> +  meta = with lib; {

If you import `stdenv`, use here `with stdenv.lib;`.
