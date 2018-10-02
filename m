From: "erikarvstedt" <erikarvstedt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] initrd.network: support predictable interface names
Date: Tue, 02 Oct 2018 18:10:36 +0000
Message-ID: <47664.c426375599@nixpkgs.nixlore.dev>
In-Reply-To: <47664@nixpkgs.nixlore.dev>
References: <47664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47664#issuecomment-426375599
X-GitHub-Login: erikarvstedt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Great, thanks for the heads-up.

I think some aspects of this PR are worth copying to your proposal:
1. [This tweak](https://github.com/NixOS/nixpkgs/pull/47664/files#diff-5c6eca5d6ffea3065ed16561bec3ca9dR111) to make single-interface initrd DHCP work the same way regardless of `usePredictableInterfaceNames` being enabled or disabled.
Most importantly this avoids forcing users to explicitly set the DHCP interface when predictable names are enabled and thus avoids breakage for upgrading users.
2. Emphasize that this fixes another overt bug, namely `initrd.network.enable` unconditionally breaking `networking.usePredictableInterfaceNames`.
3. Only copy the extra udev rules on `initrd.network.enable`. This keeps the initrd minimal and minimizes the chance of breaking existing configs. Edit: Ah, I see, we also need this for `networkd`.
4. Maybe DRY up the `predictable-interface-names` test names [like so](https://github.com/NixOS/nixpkgs/blob/76127833bd241e39339777d481bc552215668e98/nixos/tests/predictable-interface-names.nix#L12).
