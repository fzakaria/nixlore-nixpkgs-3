From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: kernel build error: "code model kernel does not support PIC mode"
Date: Fri, 23 Sep 2016 22:12:25 +0000
Message-ID: <18895.c249314649@nixpkgs.nixlore.dev>
In-Reply-To: <18895@nixpkgs.nixlore.dev>
References: <18895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18895#issuecomment-249314649
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With `export hardeningDisable=pic` I get a bit further, but not to the finish:

```
  CC      arch/x86/kernel/e820.o
arch/x86/kernel/e820.c: In function ‘early_panic’:
arch/x86/kernel/e820.c:807:2: error: format not a string literal and no format arguments [-Werror=format-security]
  early_printk(msg);
(BUILD ABORTS)
```

Is that also due to hardening flags? Or is it an upstream change? (GCC 5.3 -> 5.4 in NixOS 16.09.)
