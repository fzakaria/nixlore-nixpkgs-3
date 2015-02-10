From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: sane backends: libusb libraries are not visible
Date: Tue, 10 Feb 2015 11:05:26 +0000
Message-ID: <6223.c73681982@nixpkgs.nixlore.dev>
In-Reply-To: <6223@nixpkgs.nixlore.dev>
References: <6223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6223#issuecomment-73681982
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't know in what way sane accesses the backends. I see the `hardware.sane.extraBackends` option causes some files from the packages symlinked, so sane uses those files somehow. CC @peti (sane maintainer).

Note that libusb (compat version) is just a thin wrapper around libusb1 (consequently libusb propagates libusb1, so both are available at once). Therefore I _expect it doesn't have to_ be a problem when a backend uses libusb and frontend uses libusb1 directly.
