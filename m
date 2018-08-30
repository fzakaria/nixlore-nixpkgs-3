From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Remove meta.available checks
Date: Thu, 30 Aug 2018 16:14:36 +0000
Message-ID: <45727.c417377183@nixpkgs.nixlore.dev>
In-Reply-To: <45727@nixpkgs.nixlore.dev>
References: <45727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45727#issuecomment-417377183
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>> I cannot know if that workaround can be removed safely (without potentially breaking some other system) or not without digging into the definition of libseccomp.

> Ah, I think this is the core of the misunderstanding. Read this as is "it is always permitted to build without libseccomp, but it is enabled by default on a best-effort basis".

No. I repeat: the fact that libseccomp was made optional on Linux is only due to libseccomp not having support for RISC-V yet. It is a workaround. Once libseccomp gains support for RISC-V, the code for the workaround should be dropped entirely, since it is no longer needed. `withSeccomp` should not be a function parameter to `nix` at all, it wasn't initially and I don't know why c37b93bd52f3f5a0dd6ba2a41823c56e7f31f71e added it as a parameter. 

@LnL7,

> libseccomp isn't required on linux, I have an arm box where I disabled that because because it didn't work. 

I suppose by "it doesn't work" you mean Nix builds fail at runtime due to some ancient kernel which lacks support for it?  But that doesn't affect building Nix, right? All you need is the runtime configuration switch you mentioned?
