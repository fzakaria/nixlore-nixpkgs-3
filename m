From: "pjones" <pjones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: glibc-locales fails to compile and install on a prefixed nix installation.
Date: Mon, 20 Mar 2017 15:36:39 +0000
Message-ID: <15910.c287798017@nixpkgs.nixlore.dev>
In-Reply-To: <15910@nixpkgs.nixlore.dev>
References: <15910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15910#issuecomment-287798017
X-GitHub-Login: pjones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I ran into this bug yesterday while trying to `nixos-install` 16.09 on a new Linode instance.  

I was able to work around the issue by `cp -r` the NixOS channel into /root and patching the `locales.nix` (thanks @vrthra).  (I didn't have sufficient tooling or interest in trying `nix-user-chroot`.  Perhaps that code should be integrated into `nixos-install`?)

What do you think @lethalman?
