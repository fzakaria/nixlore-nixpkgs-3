From: "falsifian" <falsifian@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Build qemu-vm without KVM. Require KVM only for execution of VM.
Date: Fri, 27 Feb 2015 20:47:36 +0000
Message-ID: <6498.c76468827@nixpkgs.nixlore.dev>
In-Reply-To: <6498@nixpkgs.nixlore.dev>
References: <6498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6498#issuecomment-76468827
X-GitHub-Login: falsifian
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

But it looks like KVM is still required, even with this PR.  If I edit `qemu/default.nix` to assert `!x86only` and then run

```
nix-build -A vm nixos
```

I see an assertion failure. Is there some other thing this allows you to build without KVM?
