From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Improved makeOverridable
Date: Tue, 22 Aug 2017 21:00:06 +0000
Message-ID: <27319.c324150177@nixpkgs.nixlore.dev>
In-Reply-To: <27319@nixpkgs.nixlore.dev>
References: <27319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27319#issuecomment-324150177
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>     (haskellPackages.extend my-extension).overide { stdenv = my-stdenv; }

> [...] Right now in nixpkgs, the best you could get is the original, non-extended/non-overlayed haskellPackages with stdenv set to my-stdenv. [...]

> If you flip things around:

>     (haskellPackages.overide { stdenv = my-stdenv; }).extend my-extension

> Now you'll have a package set with the extensions, but without the overridden stdenv. [...]

While you are correct that this is where the problem lies, I should point out that the symptoms of breakage are a little different than you've described. Namely, the former line will simply fail, and the latter will work "correctly." The symptom is that whenever you use `extend`, it returns a package set that no longer has the `override` function, or any of the other work that might have been done by `makeOverridable`. Instead, it returns the internal view of the package set. So you can use `override` and *then* `extend`, but then you can no longer use `override`, because you can never do `extend` then `override`.
