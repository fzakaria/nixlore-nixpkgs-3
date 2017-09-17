From: "gwitmond" <gwitmond@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/6] Fix the automatic override for networking.nameservers when services.bind is enabled.
Date: Sun, 17 Sep 2017 18:26:08 +0000
Message-ID: <29503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29503
X-GitHub-Login: gwitmond
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

The Nixos-networking code assumes that when `services.bind` is enabled it means it runs in local resolver mode. This is not always true as I run Bind in master mode to host a domain and I point `networking.nameservers` to an external name server.

What happens is that my system cannot run Bind in master mode and resolve names at a remote name server.

###### Things done

This PR changes the Nixos networking configurator to check for a new attribute `resolveLocalQueries` to services.bind. It defaults to `true` to keep the existing behaviour of setting 127.0.0.1 as nameserver in /etc/resolv.conf

When that flag is set to false, it doesn't set the resolver and the standard behaviour applies. I.e.: If `networking.nameservers` is set, choose that, otherwise let resolveconf handle DHCP. etc.

See for more discussion my previous PR: https://github.com/NixOS/nixpkgs/pull/29205

Closes #29202


- Built on platform(s)
   - [X] NixOS
   - [ ] macOS
   - [ ] Linux

---
GitHub: https://github.com/NixOS/nixpkgs/pull/29503
base-commit: 3ff962d844acd0cd7919c651d8e3e333a5749898
