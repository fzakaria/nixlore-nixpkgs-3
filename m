From: "mroi" <mroi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cycle detected in Darwin->Linux cross GCC
Date: Tue, 16 Jun 2020 15:16:29 +0000
Message-ID: <88213.c644830458@nixpkgs.nixlore.dev>
In-Reply-To: <88213@nixpkgs.nixlore.dev>
References: <88213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/88213#issuecomment-644830458
X-GitHub-Login: mroi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Got it working. I think we have two separate issues:
* the cyclic dependency, which @Gaelan’s 459c60dda2406d2207d2afd90f210ffc87efde54 and my PR #90526 try to address (guess we have to just pick one solution)
* the CoreFoundation rpath being always set (see [here](https://github.com/NixOS/nixpkgs/blob/1ac5398589916a6a433e845342c9b85c4c52f5dc/pkgs/build-support/bintools-wrapper/ld-wrapper.sh#L183-L185) and [here](https://github.com/NixOS/nixpkgs/blob/fb35227b8cbfa9435ac4941ea147eed65ba517ae/pkgs/stdenv/darwin/default.nix#L388)), even when cross-compiling

This rpath creeps into the dynamic linker as part of the `glibc` build and never gets `patchelf`’d away entirely, leaving this empty rpath, which then triggers the assertion. I worked around the issue with this overlay:

```
(self: super: {
	glibcCross = if super.buildPlatform.isDarwin then (
		super.glibcCross.overrideAttrs (attrs: {
			preConfigure = attrs.preConfigure + "unset NIX_COREFOUNDATION_RPATH";
		})
	) else super.glibcCross;
})
```

A proper fix might be to set `NIX_COREFOUNDATION_RPATH` in the Darwin `stdenv`’s `preHook` only, when the host platform is Darwin?
