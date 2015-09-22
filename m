From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ati-drivers - nix store collision /lib/xorg/modules/extensions/libglx.so
Date: Tue, 22 Sep 2015 05:00:52 +0000
Message-ID: <9993.c142182133@nixpkgs.nixlore.dev>
In-Reply-To: <9993@nixpkgs.nixlore.dev>
References: <9993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9993#issuecomment-142182133
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think this should cause any problems. I think xserver is supposed to read its modules from `services.xserver.modules` list, not from anything installed by `systemPackages` or such.

BTW, to enable catalyst, you (only) need to have `services.xserver.videoDrivers = [ "ati_unfree" ]`.
