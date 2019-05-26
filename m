From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.virtualboxGuestAdditions: don't install VBoxOGL for now
Date: Sun, 26 May 2019 10:37:14 +0000
Message-ID: <61944.c495987846@nixpkgs.nixlore.dev>
In-Reply-To: <61944@nixpkgs.nixlore.dev>
References: <61944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61944#issuecomment-495987846
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> 3d support seems to rely on VBoxOGL.so being symlinked from libGL.so (which we can't)

I actually don't see a problem to do such a symlink; "vboxvideo" driver can be a special case that does that instead of using glvnd (we certainly did that years ago).
