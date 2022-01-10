From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Packaging request: chrome remote desktop
Date: Mon, 10 Jan 2022 19:02:55 +0000
Message-ID: <34084.c1009250384@nixpkgs.nixlore.dev>
In-Reply-To: <34084@nixpkgs.nixlore.dev>
References: <34084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34084#issuecomment-1009250384
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> 2\. In the code [`apply = val: {`](https://github.com/NixOS/nixpkgs/blob/acbc33e84f7ceddccd689b89a85829fa29034b79/nixos/modules/services/x11/display-managers/default.nix#L253) in `nixos/modules/services/x11/display-managers/default.nix`, why are variables `wrapper`, `desktops`, `sessionNames`, `autologinSession` under `apply`? Since `val` is used nowhere, I don't understand why `apply` should be used. There seems to be lack of documentation for `apply`. Can you explain or direct me to the documentation on how `apply` works and the reason why `apply` is used here?

`apply` is simply a method to transform the merged value of an option definitions:

https://github.com/NixOS/nixpkgs/blob/acbc33e84f7ceddccd689b89a85829fa29034b79/lib/modules.nix#L602-L604

Since `val` is ignored, it will always return the same value, no matter what we pass the option. It is basically a hack for storing data in the module system like you would with a `let` binding.
