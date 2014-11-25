From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Missing /run/opengl-driver/lib/dri/vboxvideo_dri.so
Date: Tue, 25 Nov 2014 11:31:41 +0000
Message-ID: <5051.c64386847@nixpkgs.nixlore.dev>
In-Reply-To: <5051@nixpkgs.nixlore.dev>
References: <5051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5051#issuecomment-64386847
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I see what's missing. Noone sets `hardware.opengl.package` in case of virtualbox. It seems to be preferred to define these in a module-per-driver fashion 02cef04c8187f1.
