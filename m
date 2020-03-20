From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ioping: add support for netdata
Date: Fri, 20 Mar 2020 11:05:13 +0000
Message-ID: <82985.rc395566371@nixpkgs.nixlore.dev>
In-Reply-To: <82985.rc395533281@nixpkgs.nixlore.dev>
References: <82985@nixpkgs.nixlore.dev> <82985.rc395533281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82985#discussion_r395566371
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/ioping/default.nix b/pkgs/tools/system/ioping/default.nix
> @@ -11,6 +11,12 @@ stdenv.mkDerivation rec {
>      sha256 = "10bv36bqga8sdifxzywzzpjil7vmy62psirz7jbvlsq1bw71aiid";
>    };
>  
> +  patches = [
> +    # Add support for netdata
> +    # https://github.com/koct9i/ioping/pull/41
> +    ./ioping-netdata.patch

I see: https://github.com/netdata/ioping/commit/43d15a5f7b4e3f03cb3ae2b4efca9442834e2a98
