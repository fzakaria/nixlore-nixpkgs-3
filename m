From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] actkbd module: introduce services.actkbd.brightnessControl option
Date: Tue, 16 Apr 2019 17:03:04 +0000
Message-ID: <58609.c483760086@nixpkgs.nixlore.dev>
In-Reply-To: <58609@nixpkgs.nixlore.dev>
References: <58609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58609#issuecomment-483760086
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@oxij Thank you!

> - `brightness.sh` needs some more hacking, e.g. on my laptop `ls /sys/class/backlight` gives several results (it gives both acpi backlight and intel backlight controls), I think that script will do something bad in such a situation. I would consider using some lightweight tool for that instead. E.g. I use `pkgs.light`.
Which brings me to `programs.light` option. I would just add the new options to that module instead and keep `actkbd` as module as it is.

Makes sense. I will make a new PR with changes to `programs.light` then.
