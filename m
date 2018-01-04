From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mendeley: misc cleanup/fixes
Date: Thu, 04 Jan 2018 20:45:14 +0000
Message-ID: <33396.rc159751034@nixpkgs.nixlore.dev>
In-Reply-To: <33396.rc159700626@nixpkgs.nixlore.dev>
References: <33396@nixpkgs.nixlore.dev> <33396.rc159700626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33396#discussion_r159751034
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/mendeley/default.nix b/pkgs/applications/office/mendeley/default.nix
> @@ -110,6 +118,7 @@ stdenv.mkDerivation {
>  
>      wrapProgram $out/bin/mendeleydesktop \
>        --add-flags "--unix-distro-build" \
> +      --set QTWEBENGINE_DISABLE_SANDBOX 1 \

@joachifm sorry didn't see your message until now.

Error looks like this:
```
/build/qtwebengine-opensource-src-5.6.3/src/3rdparty/chromium/sandbox/linux/seccomp-bpf-helpers/sigsys_handlers.cc:**CRASHING**:seccomp-bpf failure in syscall 0281
Received signal 11 SEGV_MAPERR 00000e003119
#0 0x7f55aa29181e <unknown>
#1 0x7f55aa291bf9 <unknown>
#2 0x7f55a5cbcdb0 <unknown>
#3 0x7f55aaac8cff <unknown>
#4 0x7f55aabddd4a <unknown>
#5 0x7f55a5cbcdb0 <unknown>
#6 0x7f55a5108a27 __GI_epoll_pwait
#7 0x7f55a46cd6e1 epoll_dispatch
#8 0x7f55a46c36b9 event_base_loop
#9 0x7f55aa28833e <unknown>
#10 0x7f55aa2c5344 <unknown>
#11 0x7f55aa2ae9b5 <unknown>
#12 0x7f55aa2ddeda <unknown>
#13 0x7f55aa2da21c <unknown>
#14 0x7f55a5cb22a5 start_thread
#15 0x7f55a51088af __GI___clone
  r8: 0000000000000002  r9: 0000000000000008 r10: 0000000000000000 r11: 0000000000000246
 r12: 00007f5591c2b3b4 r13: 0000000002244130 r14: 00007f5591c2b3f0 r15: 0000000002210690
  di: 0000000000000001  si: 00007f55ac497e31  bp: 00007f5591c2b3f0  bx: 0000000000000119
  dx: 000000000e000000  ax: 000000000e003119  cx: 00007f55a5cbba70  sp: 00007f5591c2b3b0
  ip: 00007f55aaac8cff efl: 0000000000010202 cgf: 002b000000000033 erf: 0000000000000006
 trp: 000000000000000e msk: 0000000000000000 cr2: 000000000e003119
[end of stack trace]
```
But I think this part of this PR should be removed in favor of #33434 .
