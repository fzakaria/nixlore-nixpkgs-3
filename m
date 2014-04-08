From: "kirelagin" <kirelagin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix some USB keyboards not working in initrd shell
Date: Tue, 08 Apr 2014 14:02:08 +0000
Message-ID: <2169.c39851033@nixpkgs.nixlore.dev>
In-Reply-To: <2169@nixpkgs.nixlore.dev>
References: <2169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2169#issuecomment-39851033
X-GitHub-Login: kirelagin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's the issue: Protocol is `00`.

I thought those default from `kernel.nix` will eventually go away, since `nixos-generate-config` detects everything.

I don't know if there are other places in the Kernel that do such nasty things…
This behaviour is hardcoded with ifdefs in the Kernel, so I assume it's also fine to hardcode it here.

Another option is just unconditionally adding those three modules together with `usbhid` in `kernel.nix`. But someone might have custom kernel config with those modules disabled, so it should be done in a way that won't cause a failure in this case.
