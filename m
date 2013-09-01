From: "bluescreen303" <bluescreen303@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Chromium is not adequately sandboxed on Linux 3.4
Date: Sun, 01 Sep 2013 12:00:25 +0000
Message-ID: <895.c23623587@nixpkgs.nixlore.dev>
In-Reply-To: <895@nixpkgs.nixlore.dev>
References: <895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/895#issuecomment-23623587
X-GitHub-Login: bluescreen303
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I agree.

But I'm afraid this is impossible with nix.
Nothing in the store can have setuid bits set. The nixos `security.setuidPrograms` works by creating wrappers outside of the store, which works fine for programs invoked by users (through the `PATH`).
But a binary like `libexec/chromium/chromium_sandbox` is never called directly and probably hardcoded somewhere in the chromium binary itself.

So you would need to patch chromium to point it to a `libexec/chromium/chromium_sandbox` outside the nix store, to a wrapper that points back to the real `libexec/chromium/chromium_sandbox`, hereby breaking nixpkgs' chromium for non-nixos users.

I think it's easier just to warn users of older kernels that chromium can work more safely on 3.8+.
