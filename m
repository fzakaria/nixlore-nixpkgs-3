From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS Firewall should automatically allow ports for enabled services.
Date: Thu, 13 Oct 2016 08:34:20 +0000
Message-ID: <19504.c253449618@nixpkgs.nixlore.dev>
In-Reply-To: <19504@nixpkgs.nixlore.dev>
References: <19504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19504#issuecomment-253449618
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In https://github.com/NixOS/nixpkgs/pull/12957 it was discussed whether the firewall should be enabled by default or not. The PR proposed changing the default value, and some also discussed whether modules should be allowed to open ports or not. Because it isn't obvious from the generated `configuration.nix` that the firewall is active it was discussed that at least the default value should be put in the generated configuration to that it is obvious.

How about we do the following:
1. add the default value for the firewall to `/nixos-generate-config.pl` as proposed also in #12957. This will make it easier for users to find out why certain services are unreachable.
2. improve the firewall configuration to more easily open ports of services. We can discuss that implementation in another issue.
