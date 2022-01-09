From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ping6: raw socket: Operation not permitted
Date: Sun, 09 Jan 2022 11:31:41 +0000
Message-ID: <85345.c1008280104@nixpkgs.nixlore.dev>
In-Reply-To: <85345@nixpkgs.nixlore.dev>
References: <85345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/85345#issuecomment-1008280104
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

suid'ing binaries only works via the module system, and `security.wrappers`. Just adding them to `environment.systemPackages` doesn't create the wrappers.

For `ping`, this is done in `nixos/modules/tasks/network-interfaces.nix` (using `iputils`).

If `iputils` would have provided a `ping6`, the answer would be very easy - just add it to the wrappers.

It doesn't, and I'm no fan of writing (and maintaining) our own wrapper.

Considering `inetutils` isn't part of a NixOS system, the `ping6` binary isn't available in `$PATH` - So I'd personally be inclined to say whoever adds `inetutils` to their system also needs to take care of registering the suid wrapper. This isn't any different from other binaries requiring suid bits to run as non-root.

In addition, `ping` supports pinging IPv6 for quite some years now, I'd prefer if people just would use `ping` to ping IPv6 addresses.
