From: "xrelkd" <xrelkd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo-inspect: init at 0.10.1
Date: Sat, 06 Jul 2019 17:46:26 +0000
Message-ID: <63672.rc300838042@nixpkgs.nixlore.dev>
In-Reply-To: <63672.patch.2ff8d2ab6da6@nixpkgs.nixlore.dev>
References: <63672@nixpkgs.nixlore.dev> <63672.patch.2ff8d2ab6da6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63672#discussion_r300838042
X-GitHub-Login: xrelkd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/rust/cargo-inspect/default.nix b/pkgs/development/tools/rust/cargo-inspect/default.nix
> @@ -0,0 +1,23 @@
> [...]
> +    repo = pname;
> +    rev = version;
> +    sha256 = "0rjy8jlar939fkl7wi8a6zxsrl4axz2nrhv745ny8x38ii4sfbzr";
> +  };
> +
> +  cargoSha256 = "1pxvcf991w0jfxdissvwal5slrx7vpk3rqkzwk4hxfv0mjiqxsg5";
> +
> +  meta = with stdenv.lib; {

If you're only using `stdenv.lib` you might as well just use `lib` directly here.
