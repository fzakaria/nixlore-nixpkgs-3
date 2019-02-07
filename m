From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: unifi module doesn't open port 6789
Date: Thu, 07 Feb 2019 10:13:28 +0000
Message-ID: <55377.c461359724@nixpkgs.nixlore.dev>
In-Reply-To: <55377@nixpkgs.nixlore.dev>
References: <55377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/55377#issuecomment-461359724
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey @lilyball, I took the maintainership for `unifi` only recently, so could you elaborate on what the UniFi mobile speed test is? I can't find good info about that on UBNT's support site.

`services.unifi.openPorts` includes only the minimum required ports. Depending on wether 6789 is strictly required for operation, I'd add it [there](https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/networking/unifi.nix#L128) or if not, it could be mentioned in the [doc](https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/networking/unifi.nix#L89) of `openPorts`, as 8443 is.
