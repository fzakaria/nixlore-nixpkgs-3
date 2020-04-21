From: "seqizz" <seqizz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: services.xserver.libinput: Allow configuration by input type
Date: Tue, 21 Apr 2020 12:19:51 +0000
Message-ID: <75007.c617144675@nixpkgs.nixlore.dev>
In-Reply-To: <75007@nixpkgs.nixlore.dev>
References: <75007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/75007#issuecomment-617144675
X-GitHub-Login: seqizz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Soo... this is broken again after 20.03 release. Or I am doing something wrong.

Could you tell me how can I enable natural scrolling for touchpad but disable for an external mouse? I am OK for either whitelisting or blacklisting.

I am obviously repeating myself but:

Whatever I do, (because of `services.xserver.libinput.*`'s options are placed at the bottom of the xorg config file) if I set `services.xserver.libinput.naturalScrolling`, it overrides all other options set via others. I've tested with:
- `services.xserver.extraConfig`: Not working / overriden
- `services.xserver.inputClassSections`: Not working / overriden
- `services.xserver.libinput.additionalOptions`: Couldn't manage to set an exception for a rule or device name

Release notes for 20.03 gives following line as a warning:
>  When using services.xserver.libinput (enabled by default in GNOME), it now handles all input devices, not just touchpads. As a result, you might need to re-evaluate any custom Xorg configuration. In particular, Option "XkbRules" "base" may result in broken keyboard layout.

But I am not sure if this my setup is possible/supported anymore.
