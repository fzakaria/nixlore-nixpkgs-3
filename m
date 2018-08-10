From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/libvirtd: add option to run qemu as non-root
Date: Fri, 10 Aug 2018 09:05:02 +0000
Message-ID: <37281.c412023875@nixpkgs.nixlore.dev>
In-Reply-To: <37281@nixpkgs.nixlore.dev>
References: <37281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37281#issuecomment-412023875
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, one-time manual intervention (`chown`) may be required. We can document this in release notes.

If we believe it's more important to avoid manual intervention, we can merge this with `qemuRunAsRoot` default to `true`. I'm fine with that. No problems but little impact. Most people won't even know the new option exists.

We could also change the default to `false` on new installs depending on `stateVersion`. Gives a smoother transition but is unnessarily complicated and can confuse people, so I don't really like it.
