From: "goertzenator" <goertzenator@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Split boost into multiple packages
Date: Fri, 30 Nov 2018 17:38:32 +0000
Message-ID: <45462.c443280660@nixpkgs.nixlore.dev>
In-Reply-To: <45462@nixpkgs.nixlore.dev>
References: <45462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/45462#issuecomment-443280660
X-GitHub-Login: goertzenator
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`libboost_context` is currently being copied into the `nix` output which creates a collision if `boost` is also in the current environment.

My use case is building a mixture of nix and non-nix things that require both `nix` and `boost`.  I can think of a number of work-arounds, but I just wanted to point out this issue.

```
building '/nix/store/k2x7sv95g2a6kknvi45faq8fmasllbyc-env.drv'...
collision between `/nix/store/0jwj95ckhizk9mx087y21kkdz2n1wfbj-boost-1.67_0-i586-unknown-linux-gnu/lib/libboost_context.so' and `/nix/store/9pwfxk37fsjpmbnbam0h866fzwnsvfpj-nix-2.1.3/lib/libboost_context.so'
builder for '/nix/store/k2x7sv95g2a6kknvi45faq8fmasllbyc-env.drv' failed with exit code 25
error: build of '/nix/store/k2x7sv95g2a6kknvi45faq8fmasllbyc-env.drv' failed
```
