From: "johnchandlerburnham" <johnchandlerburnham@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: How can I fix a corrupt manifest.nix?
Date: Tue, 06 Apr 2021 23:49:31 +0000
Message-ID: <18279.c814504255@nixpkgs.nixlore.dev>
In-Reply-To: <18279@nixpkgs.nixlore.dev>
References: <18279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18279#issuecomment-814504255
X-GitHub-Login: johnchandlerburnham
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry to comment on a closed issue, but I ran into the same manifest.nix + garbage collecting problem after a crash mid-rebuild and wanted to add my solution here for posterity in case someone else runs into it. 

I fixed it by building directly from the nixpkgs tarball with -I:

```
$ sudo nixos-rebuild switch -I nixpkgs=https://github.com/NixOS/nixpkgs/archive/20.09.tar.gz
```

Then you can `sudo nix-channel --update` again and `nixos-rebuild` as normal
