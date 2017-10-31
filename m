From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: QEMU has no option to be compiled w/ GTK support
Date: Tue, 31 Oct 2017 12:00:07 +0000
Message-ID: <30889.c340741314@nixpkgs.nixlore.dev>
In-Reply-To: <30889@nixpkgs.nixlore.dev>
References: <30889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30889#issuecomment-340741314
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I actually don't get a `qemu` binary?

I pushed my branch (recent master with the patch I posted previously), so we can be sure we're working with the same code:

https://github.com/dtzWill/nixpkgs/tree/experimental/qemu-gtk

Building `qemuGraphical` yields the following store path:

```
/nix/store/if0addlz6zwyykas6k4vlza5cvhixaz2-qemu-2.10.1
```

I actually didn't specify `-display gtk`, it just used the GTK interface by default apparently!
That said, inspecting the output of `--help` shows that should work.

I'll poke at this a bit more, not sure why we're seeing different results...
