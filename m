From: "rehno-lindeque" <rehno-lindeque@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: VirtualBox nixos guest missing 3D acceleration
Date: Tue, 28 Mar 2017 03:24:19 +0000
Message-ID: <18457.c289651824@nixpkgs.nixlore.dev>
In-Reply-To: <18457@nixpkgs.nixlore.dev>
References: <18457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18457#issuecomment-289651824
X-GitHub-Login: rehno-lindeque
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> BTW, setting `videoDrivers = [ "virtualbox" ];` on the guest nixos config is supposed to do all this automatically.

@vcunat @cgo To clarify, the expression above makes use of virtualbox's `VBoxOGL.so` for hardware acceleration. Without this you get software-only rendering for 3D graphics. Never-the-less I wouldn't recommend this ugly hack unless you specifically need it or want to submit a PR.
