From: "heydojo" <heydojo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: linux-firmware-nonfree does not contain the ipw2200-firmware
Date: Sat, 13 Feb 2016 21:15:33 +0000
Message-ID: <12980.c183755689@nixpkgs.nixlore.dev>
In-Reply-To: <12980@nixpkgs.nixlore.dev>
References: <12980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12980#issuecomment-183755689
X-GitHub-Login: heydojo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Well the IBM T43 was released in 2005.

You sir have an antique on your hands. They don't build them like that any more. :)

> So I guess we'd need to add an nixexpr for the ipw2200 firmware package?

Yes. That is correct.

Changing :
https://gist.github.com/heydojo/89526c6dacca6ed61236
then creating os-specific/linux/firmware/intel2200BGFirmware/default.nix
https://gist.github.com/heydojo/942a4790ac6baaf79422
and adding:

```
intel2200BGFirmware = callPackage ../os-specific/linux/firmware/intel2200BGFirmware { };
```

to pkgs/top-level/all-packages.nix in the ### OS-SPECIFIC section may do it.
Let me know how you get on :+1:
