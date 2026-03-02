From: "tylerjl" <tylerjl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: VirtualBoxOVA does not work for more than 64gb baseImageSize
Date: Mon, 02 Mar 2026 21:38:01 +0000
Message-ID: <59867.c3987053971@nixpkgs.nixlore.dev>
In-Reply-To: <59867@nixpkgs.nixlore.dev>
References: <59867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/59867#issuecomment-3987053971
X-GitHub-Login: tylerjl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> There seems to be a regression with 25.11. I have this problem even with sub 64 GB images, cptfs just hangs at 100% CPU pretty much regardless the image size. Is there a workaround, so I can build ova images again?

@con-f-use I narrowed down the issue with overall size really dragging down `cptofs` to the point that it just... never completes. I'm unsure whether this could have negative unintended consequences, but you can get to successful image builds again with this:

```nix
{ ... }: {
  # NB: I have not tested this thoroughly!
  virtualbox.baseImageFreeSpace = 10 * 1024;
  virtualisation.diskSize = "auto";
}
```

By default, the free disk space is 30G and disk size is set at 50G. We almost certainly should prefer to fix whatever happened with `cptofs` upstream but in the interim, that configuration snippet should help.
