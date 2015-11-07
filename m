From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: core packages: long interpreter lines with long nix store path prefix
Date: Sat, 07 Nov 2015 08:05:58 +0000
Message-ID: <10854.c154653070@nixpkgs.nixlore.dev>
In-Reply-To: <10854@nixpkgs.nixlore.dev>
References: <10854@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10854#issuecomment-154653070
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What is the purpose of using env in the shebang paths here?

Maybe env isn't even used in these particular cases, but it will certainly be needed in some, as discussed in #6227, `/usr/bin/env` is not present in chroots so can't be used during build (that would be one way to improve this problem).

But in this case the store prefix is so long that even single occurrence is a problem - 113 characters up to the dash after hash, and then you need package name with version and the inner path... Note that the limit of 127 is in the kernel, so we can't affect that on non-NixOS. I don't see what can be done except for shortening the path somehow (e.g. via proot).
