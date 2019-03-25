From: "elasticdog" <elasticdog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bazelisk: init at 0.0.3
Date: Mon, 25 Mar 2019 14:07:48 +0000
Message-ID: <56867.rc268657060@nixpkgs.nixlore.dev>
In-Reply-To: <56867.rc268407079@nixpkgs.nixlore.dev>
References: <56867@nixpkgs.nixlore.dev> <56867.rc268407079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56867#discussion_r268657060
X-GitHub-Login: elasticdog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/bazelisk/default.nix b/pkgs/development/tools/bazelisk/default.nix
> @@ -0,0 +1,23 @@
> [...]
> +  modSha256 = "1f73j6ryidzi3kfy3rhsqx047vzwvzaqcsl7ykhg87rn2l2s7fdl";
> +
> +  meta = with stdenv.lib; {
> +    description = "A user-friendly launcher for Bazel";
> +    homepage = https://github.com/philwo/bazelisk;
> +    license = licenses.asl20;
> +    maintainers = with maintainers; [ elasticdog ];
> +    platforms = platforms.unix;

@kalbasit never mind...looks like I was reading the previous version of `buildGoPackage` before it was moved, and not `buildGoModule`.
