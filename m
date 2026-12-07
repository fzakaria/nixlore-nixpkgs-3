From: "SJ-Fang23" <SJ-Fang23@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] wechat-uos: 4.1.1.7 -> 4.1.13.23
Date: Mon, 07 Dec 2026 02:39:37 +0000
Message-ID: <585494.rc4820321954@nixpkgs.nixlore.dev>
In-Reply-To: <585494.rc4819317953@nixpkgs.nixlore.dev>
References: <585494@nixpkgs.nixlore.dev> <585494.rc4819317953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585494#discussion_r4820321954
X-GitHub-Login: SJ-Fang23
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261207023937.ExbetqcJC_1g-MvthgueUZ964fgY3Q6SV-sqQCFlYm0@z>

> diff --git a/pkgs/by-name/we/wechat-uos/package.nix b/pkgs/by-name/we/wechat-uos/package.nix
> @@ -182,6 +192,19 @@ let
>          runHook postInstall
>        '';
>  
> +      postInstall = ''
> +        appEx="$out/opt/apps/com.tencent.wechat/files/RadiumWMPF/runtime/WeChatAppEx"
> +        if [ -e "$appEx" ]; then

Thanks! I checked the 4.1.13.23 debs for every supported system (amd64, arm64 and loongarch64): `opt/apps/com.tencent.wechat/files/RadiumWMPF/runtime/WeChatAppEx` is present and executable in all of them. All supported systems are Linux and `src` already throws for anything else, so the runtime `[ -e ]` test was unnecessary. I removed it and wrap the file unconditionally; if upstream ever drops it, `wrapProgramShell` fails the build instead of silently skipping the wrapper. This also matches the existing `wechat` package, which handles `WeChatAppEx` unconditionally.

Fixed in https://github.com/SJ-Fang23/nixpkgs/commit/25e4d127c6b346de9b514a00a7b6f93c661bd86b.

Assisted-by: omp deepseek/deepseek-flash
