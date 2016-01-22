From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] packer: 0.7.5 -> 0.8.6
Date: Fri, 22 Jan 2016 12:42:44 +0000
Message-ID: <12533.c173910374@nixpkgs.nixlore.dev>
In-Reply-To: <12533@nixpkgs.nixlore.dev>
References: <12533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12533#issuecomment-173910374
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Like, I recognize the downsides to that point as well (equivalence to the outside world and entanglement) but what I mean by "un-distro-like" is that giving every package its own unique set of dependencies feels like a bit of a cop-out. Distributions are usually about picking canonical versions that they know work and don't have security issues and so on. If we start autogenerating those things, let's say someone finds a security bug in `goamz` because (hypothetically) it doesn't check certificates properly. Now I can't just fix it in go-packages.nix, but need to dig around in case someone else included a custom version inside a package like this. More likely, nobody will notice until a new version of packer is released, assuming that hashicorp noticed the advisory and remembered to update it themselves. Hashicorp is generally fairly good, but I have less faith in smaller and less actively maintained projects.
