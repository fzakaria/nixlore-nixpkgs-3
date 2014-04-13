From: "kirelagin" <kirelagin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix some USB keyboards not working in initrd shell
Date: Sun, 13 Apr 2014 07:16:01 +0000
Message-ID: <2169.c40301300@nixpkgs.nixlore.dev>
In-Reply-To: <2169@nixpkgs.nixlore.dev>
References: <2169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2169#issuecomment-40301300
X-GitHub-Login: kirelagin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@edolstra BTW, while we are still here, I just thought that probably the right thing to do is to include those three modules in `availableKernelModules`, since having a working keyboard in initrd is very important we should no rely on `nixos-generate-config` because sometimes people change keyboards without rerunning it (no one is crazy enough to regenerate hardware configuration when he buys a new keyboard).
Another option is building another set of modules for initrd with those three disabled. This way `usbhid` won't be ignoring those keyboards during initrd.
