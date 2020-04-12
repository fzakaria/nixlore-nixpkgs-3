From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: xsane fails to start with segmentation fault
Date: Sun, 12 Apr 2020 10:36:43 +0000
Message-ID: <84753.c612594848@nixpkgs.nixlore.dev>
In-Reply-To: <84753@nixpkgs.nixlore.dev>
References: <84753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/84753#issuecomment-612594848
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I cannot reproduce on 20.03 by building and running xsane from your git commit.
However, SANE is impure even on NixOS. Sane backends are loaded from LD_LIBRARY_PATH so it is possible that one of the backends pulls one version of libusb and xsane the other. Since when I tested I still have the LD_LIBRARY_PATH of 20.03 it behaves differently.
