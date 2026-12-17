From: "GraysonTinker" <GraysonTinker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] go_1_28: init at 1.28rc1
Date: Thu, 17 Dec 2026 18:07:01 +0000
Message-ID: <603867.rc4966825070@nixpkgs.nixlore.dev>
In-Reply-To: <603867.patch.974ae4c06214@nixpkgs.nixlore.dev>
References: <603867@nixpkgs.nixlore.dev> <603867.patch.974ae4c06214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603867#discussion_r4966825070
X-GitHub-Login: GraysonTinker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261217180701.kkQUkPJ1M-a-noGlYjEF9IJ26sE2kGvZhb8D9yxhdiU@z>

> diff --git a/pkgs/development/compilers/go/1.28.nix b/pkgs/development/compilers/go/1.28.nix
> @@ -0,0 +1,44 @@
> [...]
> +  buildGoModule = buildGo128Module;
> +  internalPIESupport = {
> +    android = [ "arm64" ];
> +    darwin = [
> +      "amd64"
> +      "arm64"
> +    ];
> +    linux = [

FreeBSD support got reverted, I'm afraid
