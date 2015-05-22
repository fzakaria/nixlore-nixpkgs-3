From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ssh server secure configuration
Date: Fri, 22 May 2015 11:19:24 +0000
Message-ID: <5809.c104624553@nixpkgs.nixlore.dev>
In-Reply-To: <5809@nixpkgs.nixlore.dev>
References: <5809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5809#issuecomment-104624553
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@user318, your configuration file is very reasonable, but we cannot ship that kind of default, because users may need to connect to a NixOS server using ancient software, and then they'll need the full spectrum of algorithms enabled. It would be great to extend the documentation of the relevant options in `configuration.nix`, though, to suggest secure defaults. Would you mind creating a PR that does that based on your personal configuration choices?

As for the `moduli` file, I'll make the necessary changes as part of https://github.com/NixOS/nixpkgs/pull/5870.
