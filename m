From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Chromecast doesn't work with NixOS firewall enabled
Date: Fri, 01 May 2020 19:22:17 +0000
Message-ID: <49630.c622526476@nixpkgs.nixlore.dev>
In-Reply-To: <49630@nixpkgs.nixlore.dev>
References: <49630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/49630#issuecomment-622526476
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@flokli unfortunately I'm not familiar with this topic (didn't try to use a Chromecast with Chromium yet)

For now it seems like a good idea at least to document this in the wiki: https://nixos.wiki/wiki/Chromium

Additionally we could consider adding an option to the firewall module (maybe something generic like `allowLanDiscovery` or specific options like `allowUpnp`) or to the Chromium module (for the CLI flag + Avahi). But I'm not sure if that would help enough to justify the additional module options (though a generic firewall option for such things could be pretty useful).
