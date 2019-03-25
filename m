From: "elasticdog" <elasticdog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bazelisk: init at 0.0.3
Date: Mon, 25 Mar 2019 05:43:00 +0000
Message-ID: <56867.rc268494699@nixpkgs.nixlore.dev>
In-Reply-To: <56867.rc268407079@nixpkgs.nixlore.dev>
References: <56867@nixpkgs.nixlore.dev> <56867.rc268407079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56867#discussion_r268494699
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

@marsam Thank you...I've pushed an updated commit with all of your suggestions. For my own future benefit, how did you notice this? Knowing that the Go stuff typically supports Cygwin, from reading the source of `buildGoModule`, or is there a way to dump the final metadata after building?

@kalbasit It looks like the historical change to automatically set the `homepage` from the `goPackagePath` (via https://github.com/NixOS/nixpkgs/commit/40702af9365a6e5de71f9af3c930575c9ed0d426) may have gotten accidentally removed when `buildGoPackage` was shuffled around in a0d835e95d3e99d57e14adc6116e2b498f32f323 and 28435e47b149623dd55b83aee3b016063d9d391b. Was that intentional?
