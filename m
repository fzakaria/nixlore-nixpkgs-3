From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: security.lockKernelModules hides(?) /boot device
Date: Wed, 06 Sep 2017 17:58:46 +0000
Message-ID: <29019.c327564577@nixpkgs.nixlore.dev>
In-Reply-To: <29019@nixpkgs.nixlore.dev>
References: <29019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29019#issuecomment-327564577
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dezgeg I'm interested in improving the ordering. Can you elaborate? I'm unsure how ordering relates to this problem, as the unit is activated after `multi-user.target`, so I'd expect it to run after all filesystems that are part of normal startup have been mounted. Is that not the case? 

Not being able to mount other filesystems (whose modules are not already loaded) once the system has entered normal operation is expected. I'd like to add filesystem modules per @edolstra's suggestion (maybe there could be a `system.fsModules` to complement `system.fsPackages`, but then again this is a fairly niche problem so perhaps not worth it).
