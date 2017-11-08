From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pygmentex: update src
Date: Wed, 08 Nov 2017 23:51:17 +0000
Message-ID: <31405.c343000697@nixpkgs.nixlore.dev>
In-Reply-To: <31405@nixpkgs.nixlore.dev>
References: <31405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31405#issuecomment-343000697
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Mic92 It stopped building on unstable NixOS with the error message:

```
unpacking source archive /tmp/nix-build-source.drv-2/pygmentex.zip
suspicious ownership or permission on ‘/nix/store/f7y42xwy0h04xvi2rncnycpd3m7kiv0j-source’; rejecting this build output
```

I was told on IRC that  there has recently been some security changes within nix, to present exploits based on impure file permissions, and the reported error could be related to it.

I fixed it by tagging pygmentex in its repository and downloading directly from it, instead of CTAN.

If this change on nix is backported to 17.09, this fix should also be.
