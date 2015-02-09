From: "bstrik" <bstrik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: sane backends: libusb libraries are not visible
Date: Mon, 09 Feb 2015 22:15:41 +0000
Message-ID: <6223.c73602252@nixpkgs.nixlore.dev>
In-Reply-To: <6223@nixpkgs.nixlore.dev>
References: <6223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6223#issuecomment-73602252
X-GitHub-Login: bstrik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, I made a package for a Brother scanner(A). This package needs libusb and is correctly stored in the nix-store. I made package (A) known to sane (B) by using:

hardware.sane.extraBackends = [ pkgs.A ];

I can see that some so-files (from A) are present in the directories (of B) as expected.
The point is that those so-files need libusb-compat (libusb) which is a buildInput in pkg A.
But pkg A is not referenced in the buildInputs of pkg B. Pkg B is linked against libusb1.

  saneBackends = callPackage ../applications/graphics/sane/backends.nix {
    gt68xxFirmware = config.sane.gt68xxFirmware or null;
    snapscanFirmware = config.sane.snapscanFirmware or null;
    hotplugSupport = config.sane.hotplugSupport or true;
    libusb = libusb1; <<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<!!!!!!!!!!!!!!!!!!!!
  };

And here we have our problem.

Is it possible to make all buildInputs of A known to B?

How can I solve this?
Eagerly awaiting your response.

Btw I have the same problem with printdrivers in relation to cups.
