From: "p-alik" <p-alik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: services.xserver.synaptics.enable=true causes exception while upgrading to 19.9
Date: Wed, 16 Oct 2019 06:45:59 +0000
Message-ID: <71194.c542547897@nixpkgs.nixlore.dev>
In-Reply-To: <71194@nixpkgs.nixlore.dev>
References: <71194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/71194#issuecomment-542547897
X-GitHub-Login: p-alik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Could you try?
> 
> ```
> services.xserver.libinput.enable = false;
> services.xserver.synaptics.enable = true;
> ```

No exception if both are set explicitly as suggested. It seems [libinput's default](https://nixos.org/nixos/options.html#libinput.e) causes the exception, because without explicit `services.xserver.libinput.enable = false;` `nixos-rebuild` fails.
