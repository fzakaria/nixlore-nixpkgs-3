From: "xaverdh" <xaverdh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: makeModulesClosure referencing nonsensical modules
Date: Tue, 06 Aug 2019 09:13:28 +0000
Message-ID: <57421.c518584291@nixpkgs.nixlore.dev>
In-Reply-To: <57421@nixpkgs.nixlore.dev>
References: <57421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/57421#issuecomment-518584291
X-GitHub-Login: xaverdh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Whatever the reason, I can confirm that `kernelParams` is somehow getting mixed up with the kernel modules. I have `i915.enable_psr=1` in my `kernelParams` for example,and get
```modinfo: ERROR: Module alias enable_psr=1 not found.```.
