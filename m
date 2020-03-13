From: "lopsided98" <lopsided98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gcc: fix building cross-compiler on 32-bit host platforms
Date: Fri, 13 Mar 2020 21:52:25 +0000
Message-ID: <82510.rc392503096@nixpkgs.nixlore.dev>
In-Reply-To: <82510.rc392497132@nixpkgs.nixlore.dev>
References: <82510@nixpkgs.nixlore.dev> <82510.rc392497132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82510#discussion_r392503096
X-GitHub-Login: lopsided98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/gcc/builder.sh b/pkgs/development/compilers/gcc/builder.sh
> @@ -201,11 +201,11 @@ postConfigure() {
>  
>  
>  preInstall() {
> +    mkdir -p "$out/${targetConfig}/lib"

Those directories should always be created. I think the logic for the conditional below is correct (other than `is64bit` referring to wrong platform). On 32-bit platforms, there should only be a `lib` directory. On 64-bit platforms, there should be `lib` and `lib64`, which should be linked unless multilib is enabled.

It doesn't seem to break anything to have `lib64` on 32-bit as well (since it happens unintentionally in the armv7l cross compiler), but that kind of change seems out of scope for this PR.
