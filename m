From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] makeWrapper: Fail loudly when misused
Date: Wed, 09 Aug 2017 09:57:43 +0000
Message-ID: <24944.rc132139820@nixpkgs.nixlore.dev>
In-Reply-To: <24944.patch.e1d46c0c4d3b@nixpkgs.nixlore.dev>
References: <24944@nixpkgs.nixlore.dev> <24944.patch.e1d46c0c4d3b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24944#discussion_r132139820
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/setup-hooks/make-wrapper.sh b/pkgs/build-support/setup-hooks/make-wrapper.sh
> @@ -24,6 +33,8 @@ makeWrapper() {
>      local params varName value command separator n fileNames
>      local argv0 flagsBefore flags
>  
> +    assertExecutable "${file}"

I think this should be `original` instead of `file`
