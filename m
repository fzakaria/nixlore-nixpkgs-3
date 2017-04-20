From: "Nadrieril" <Nadrieril@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/{firewall,nat}: Standardize around an iptables-restore / nftables solution
Date: Thu, 20 Apr 2017 16:01:36 +0000
Message-ID: <4155.c295792096@nixpkgs.nixlore.dev>
In-Reply-To: <4155@nixpkgs.nixlore.dev>
References: <4155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/4155#issuecomment-295792096
X-GitHub-Login: Nadrieril
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is not a new problem. Every daemon that changes firewall rules has to deal with admins trashing the rules (just google `"<service> iptables-restore"` to see). Services usually recommend some kind of workaround: libvirt supports reloading its rules on receiving a HUP signal; fail2ban makes it easy to grep on `f2b-*` chains; etc.

Rather than trying to make service-specific workarounds, I think it would be sufficient to make declarative rules easier to filter out.

Here is what I suggest:
- add a common `service.iptables` option with a thin wrapper around `iptables-restore` rules that would force any defined chain name to start with `"nixos-"`. It would need to redirect the usual `INPUT`, `FOWARD`, etc. chains accordingly (see also https://github.com/NixOS/nixpkgs/pull/12940).
  The interface could look something like:

  ```nix
  service.iptables.filter.nixos-forward = ''
    -s 10.0.0.0/24 -j ACCEPT
    -j DROP
  '';
  ```
  There's probably a better interface than this but the idea is to be able to filter out nixos-defined rules easily

- make firewall.nix and nat.nix use this new interface

- on firewall reload:
  - filter out nixos-specific chains from the output of `iptables-save`
  - generate the new nixos-specific rules as an `iptables-restore` file fragment
  - call `iptables-restore` with the concatenation of the two previous steps

This would allow arbitrarily complex firewall setups, apply them atomically, and interact seamlessly with daemons like fail2ban.
This may be a good rfc to submit to https://github.com/NixOS/rfcs.

Further steps may be:
- implementing a similar interface for nftables
- allowing to choose between iptables and nftables for firewall.nix and nat.nix
- coming up with more abstractions to build on top of these interfaces (see e.g. https://github.com/NixOS/nixpkgs/issues/23181, https://github.com/NixOS/nixpkgs/pull/18842#issuecomment-249292527, https://github.com/NixOS/nixpkgs/pull/22586)
