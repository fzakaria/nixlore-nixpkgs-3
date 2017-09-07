From: "NeQuissimus" <NeQuissimus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Support for Zulu on AArch64
Date: Thu, 07 Sep 2017 02:19:27 +0000
Message-ID: <28977.c327664015@nixpkgs.nixlore.dev>
In-Reply-To: <28977@nixpkgs.nixlore.dev>
References: <28977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/28977#issuecomment-327664015
X-GitHub-Login: NeQuissimus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@edude03 If you're willing, we can work on this together. I don't have an AArch64...

We can do this to detect an AArch64:
```
if stdenv.system == "aarch64-linux" ...
```

And add `"aarch64-linux"` to the `meta.platforms`.
A few things will need to be altered, mostly things that determine the eventual value of `src` (which itself contains `_x64` right now, also needs to be moved out)

Make a PR and I will try to help as much as I can.
(And while we're at it, let's also update Zulu)
