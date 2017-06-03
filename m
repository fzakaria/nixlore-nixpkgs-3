From: "kampfschlaefer" <kampfschlaefer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: "nixos-rebuild switch" kills container networking 2
Date: Sat, 03 Jun 2017 20:40:39 +0000
Message-ID: <26342.c306000173@nixpkgs.nixlore.dev>
In-Reply-To: <26342@nixpkgs.nixlore.dev>
References: <26342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/26342#issuecomment-306000173
X-GitHub-Login: kampfschlaefer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey @danbst, I think your test-case is showing a different problem then what you intend.

In your test you are *restart*ing the network-setup service. Even if that and all its dependencies had the ability to *reload* your test would not use that as you explicitly asked for restart.
The problem this now shows is that the containers need networking and thus should be restarted too.

The other part we probably should address is to make sure `systemctl reload network-setup` really reloads the network only adapting changed settings. Currently I think there are still parts in the networking services that can only restart instead of reload. And probably there will always be some places where a reload won't do it, for example when the first bridge is switched from stp=false to stp=true.
