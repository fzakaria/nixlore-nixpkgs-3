From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Sharp audio spikes after nix-channel update to 18.09
Date: Sun, 17 Feb 2019 00:18:29 +0000
Message-ID: <55914.c464402194@nixpkgs.nixlore.dev>
In-Reply-To: <55914@nixpkgs.nixlore.dev>
References: <55914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/55914#issuecomment-464402194
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Pretty sure that is what it is.

You can put the following in your `configuration.nix` as that change isn't going to see `18.09`
```nix
hardware.pulseaudio.daemon.config.flat-volumes = "no";
```

Also note that this won't stop all audio spikes, so when relative volumes degrade there can be a mishap, but most gui applications allow you to fix this intuitively.
