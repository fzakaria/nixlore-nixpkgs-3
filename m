From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS Firewall should automatically allow ports for enabled services.
Date: Sat, 07 Jan 2017 17:31:36 +0000
Message-ID: <19504.c271097412@nixpkgs.nixlore.dev>
In-Reply-To: <19504@nixpkgs.nixlore.dev>
References: <19504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19504#issuecomment-271097412
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

#### Documentation:
> And most importantly, document the convention so it can be linked if such questions come up again.

It is actually documented by now - [nixpkgs-manual: 12.4. New modules](https://nixos.org/nixpkgs/manual/#idm140737317260576):
> - Ensure that the module respect other modules functionality.
>   - For example, enabling a module should not open firewall ports by default.

#### OpenSSH exception:
> This has been discussed in the past, but the consensus was that services shouldn't open ports in the firewall automatically because this should be an admin decision.

+1

And I would also suggest removing that functionality from the `openssh` module (for the next release). Especially since this can cause unexpected problems, e.g. by using the following option:
```
services.openssh.listenAddresses = [ {
  addr = "192.168.1.1";
  port = 123;
} ];
```
Now OpenSSH will be listening on port 123 but since `services.openssh.ports` is still set to `[ 22 ]` the firewall will be accepting new TCP connections to port 22 but not to port 123.

> SSH was an exception for historical reasons (we didn't want to risk locking people out of their machines by blocking port 22), IIRC.

This is indeed a big problem (they should be able to fix this by booting to an older configuration via GRUB tho).

But we could probably find a way to create a smooth transition, e.g. by:
1) Including that in the release notes (+ email, website (download section), etc.)
2) Print a warning if OpenSSH is enabled (and the port isn't in `allowedTCPPorts`)

Or we should at least add an option like `openInFirewall` and probably change that default to false after printing a warning for a while (imho).
