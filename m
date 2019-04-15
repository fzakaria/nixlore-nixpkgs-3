From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jack module: init
Date: Mon, 15 Apr 2019 20:53:02 +0000
Message-ID: <57712.c483414168@nixpkgs.nixlore.dev>
In-Reply-To: <57712@nixpkgs.nixlore.dev>
References: <57712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57712#issuecomment-483414168
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nice! Thanks for putting effort into NixOSifying this.

The first patch LGTM.

The second patch:

- first line of the commit message should be "nixos/jack: init" or similar,
- `extraPackages` option looks superfluous to me,
- `enable32BitAlsaPlugins` should be an option, like `hardware.pulseaudio.support32Bit` and `hardware.opengl.driSupport32Bit`, the current definition is always `true` AFAICS.
- "/home/jackaudio" -> "/var/lib/jackaudio",
- that user needs a static uid, I think,
- you can't use `createHome` there, the home directory needs to be created on every startup if it does not exist, else things are very easy to break.

From the top of my head, see the tor service module for how to do all these user- and home-related things properly.

I would also rename

- `services.jack.pcmPlugin` -> `services.jack.alsa.enable`
- `services.jack.dbusSupport` -> services.jack.dbus.enable`
- both `startupOptions` -> `extraOptions`

as common in other modules.

I would also add `services.jack.a2jmidid.package` option for completeness and put all `jackd` options under `services.jack.jackd` for homogeneity.

> The only sad thing is that I have not found a way to make jack1 work correctly in promiscuous mode:

Hm, I had it working before, I'll play with it sometime later.
