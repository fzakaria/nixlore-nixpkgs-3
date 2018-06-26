From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Window manager 'gnome3' not found
Date: Tue, 26 Jun 2018 08:40:54 +0000
Message-ID: <42602.c400228839@nixpkgs.nixlore.dev>
In-Reply-To: <42602@nixpkgs.nixlore.dev>
References: <42602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/42602#issuecomment-400228839
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`Window manager 'gnome3' not found.` is expected. Since `sessionType=gnome3`, both `windowManager` and `desktopManager` will be set to `gnome3`:

https://github.com/NixOS/nixpkgs/blob/1b3111e4361fdc337390448b22b4271437e7efc6/nixos/modules/services/x11/display-managers/default.nix#L144-L147

When we cannot find `gnome3` WM, we will try the DE and succeed. This code is really terrible so we want to replace it: https://github.com/NixOS/nixpkgs/issues/39871

----

I do think this is the same bug as https://github.com/NixOS/nixpkgs/issues/24298, the error might just have changed slightly. For now, I recommend using a different DM (GDM, lightdm or SLiM).
