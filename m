From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: networkmanagerapplet doesn't find icons as user package
Date: Mon, 03 Jul 2023 17:28:02 +0000
Message-ID: <32730.c1618919225@nixpkgs.nixlore.dev>
In-Reply-To: <32730@nixpkgs.nixlore.dev>
References: <32730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32730#issuecomment-1618919225
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I was under the impression that enabling the service was [installing the same package implicitly](https://github.com/nix-community/home-manager/blob/8c66b46a86afa21763766ef97d7c8be5f3954e2b/modules/services/network-manager-applet.nix#L36)

No, it does not. One of the benefits of the Nix model is that dependencies do not need to be installed globally for software to be able to use them, they just need to be present in the Nix store, which is what Nix ensures.

The `systemd.user.services.network-manager-applet` home-manager option basically just creates a single Nix store derivation with a `.service` file and `home-manager` then places it in the correct place in your profile where systemd can see it, nothing more.

So if you want your session to pick up icons from a package, you need to explicitly install it to the session (e.g. with `home.packages` option). It would be sensible for `services.network-manager-applet.enable` option to do it for you. Possible reasons why it does not include:

- Everybody using nm-applet had it already installed some other way they did not notice the hm module was not installing it.
- Or they had an icon theme installed, which included the icon.
- Or if they did not, they did not care enough about the missing icon.
- Installing it has other downsides (e.g. it will be started twice due to autostart files in the package).
