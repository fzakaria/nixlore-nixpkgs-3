From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Remove meta.available checks
Date: Wed, 29 Aug 2018 21:48:21 +0000
Message-ID: <45727.c417117458@nixpkgs.nixlore.dev>
In-Reply-To: <45727@nixpkgs.nixlore.dev>
References: <45727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45727#issuecomment-417117458
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It sounds like we have consensus with the compromise. That's a relief.

But for posterity, let me respond to the points:

> ```
> , withLibseccomp ? libseccomp.meta.available, libseccomp
>  ```
> I cannot know if that workaround can be removed safely (without potentially breaking some other system) or not without digging into the definition of `libseccomp`.

Ah, I think this is the core of the misunderstanding. Read this as is "it is *always* permitted to build without `libseccomp`, but it is enabled by default on a best-effort basis".

> ```
> , withLibseccomp ? !stdenv.hostPlatform.isRiscV, libseccomp
> ```

This reads as "it is *always* permitted to build without `libseccomp`, but it is enabled by default except on RISC-V".

```
, withLibseccomp ? !stdenv.hostPlatform.isRiscV, libseccomp
}:

asset !stdenv.hostPlatform.isRiscV -> withLibseccomp;
```
This reads as "`libseccomp` is required on all but RISC-V, where it is optional but enabled by default."

The differences here are modal, just like https://tools.ietf.org/html/rfc2119. `asserts`, or better, `meta.broken`, do MUST and MUST NOT, defaults for `withXXX` and `enableXXX` do SHOULD and SHOULD NOT. `dependency.meta.available` or `any (lib.meta.platformMatch stdenv.hostPlatform) dependency.meta.platforms` is a better `true` because it skips obeying the "SHOULD" where it would cause problems.
