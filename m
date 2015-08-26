From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Don't conflate dependencies in `setup.sh`
Date: Wed, 26 Aug 2015 12:31:53 +0000
Message-ID: <4855.c134984038@nixpkgs.nixlore.dev>
In-Reply-To: <4855@nixpkgs.nixlore.dev>
References: <4855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/4855#issuecomment-134984038
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Alternative approach**. Because packages like flex, pkgconfig, ecc. are usually (or always) used as nativeBuildInputs, what about setting for them a `nix-support/native-build-input` ?

We get rid of native vs cross build inputs, and instead each package declare itself as native vs cross build input, or in general its role in the build process.

Otherwise it's a maintainance burden to understand which package goes native vs cross, or also renaming this kind of variables. We'll only have one buildInputs.

In general tools are native, libraries are cross. The multi output branch should even help with this distinction, of course with the possibility to override the role.

It's not much useful to keep using native vs cross, if one (like me) is not going or forget to use it. So just let's make this automatic.
