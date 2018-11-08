From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: syncthing: hardcoded gui settings in unit file
Date: Thu, 08 Nov 2018 16:10:34 +0000
Message-ID: <49805.c437052855@nixpkgs.nixlore.dev>
In-Reply-To: <49805@nixpkgs.nixlore.dev>
References: <49805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/49805#issuecomment-437052855
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One problem that remains is the configuration for the listen address for data transfers. The choice of the port there is rather important (because it needs to interact with the firewall) yet this setting cannot be changed through the command line.

As far as I can tell, the only viable solution to make this stuff configurable via Nix is to manipulate the appropriate settings into the config file every time syncthing starts, which is easy enough considering it's a simple XML file.
