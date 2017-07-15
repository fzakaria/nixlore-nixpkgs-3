From: "emmanuelrosa" <emmanuelrosa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: xfce plugins aren't found on reboot
Date: Sat, 15 Jul 2017 16:35:39 +0000
Message-ID: <27339.c315545815@nixpkgs.nixlore.dev>
In-Reply-To: <27339@nixpkgs.nixlore.dev>
References: <27339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27339#issuecomment-315545815
X-GitHub-Login: emmanuelrosa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@edolstra, I see you are the maintainer for some XFCE packages so perhaps I can pick your brain for a moment. 

I don't understand how the XFCE panel is able to find non-core plugins, such as `xfce4_whiskermenu_plugin`. 

I checked the XFCE panel's Nix store path, and as I expected, didn't find any symlinks to plugins in other Nix store paths. I checked the `cmdline` and environment of a running panel and nothing stood out. I saw the panel's wrapper, but it seems it's main purpose is to add Gstreamer. Based on the OP's description I'm leaning toward *activation*, although it runs at boot. So... yeah, I'm stumped.
