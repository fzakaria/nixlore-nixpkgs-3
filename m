From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] libsigsegv: add enableSigbusFix option (fix bug related to old kernels)
Date: Sun, 27 Aug 2017 14:53:01 +0000
Message-ID: <28536.rc135413672@nixpkgs.nixlore.dev>
In-Reply-To: <28536.patch.3eca1c5500aa@nixpkgs.nixlore.dev>
References: <28536@nixpkgs.nixlore.dev> <28536.patch.3eca1c5500aa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28536#discussion_r135413672
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libsigsegv/sigbus_fix.patch b/pkgs/development/libraries/libsigsegv/sigbus_fix.patch
> @@ -0,0 +1,8 @@
> +--- a/src/signals.h	2017-08-23 14:07:05.000000000 +0100
> ++++ b/src/signals.h	2017-08-23 14:06:53.000000000 +0100
> +@@ -18,4 +18,4 @@
> + /* List of signals that are sent when an invalid virtual memory address
> +    is accessed, or when the stack overflows.  */
> + #define SIGSEGV_FOR_ALL_SIGNALS(var,body) \
> +-  { int var; var = SIGSEGV; { body } }
> ++  { int var; var = SIGSEGV; { body } var = SIGBUS; { body } }

Ugh, changing this macro is a black magic, really.  I'm confident about this patch without deep study only thanks to some other uses with multiple signals (e.g. `signals-macos.h`).
