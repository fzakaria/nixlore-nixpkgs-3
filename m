From: "cawilliamson" <cawilliamson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: open-vm-tools doesn't enable display autoscaling on Wayland
Date: Thu, 30 Aug 2018 09:41:47 +0000
Message-ID: <45751.c417257996@nixpkgs.nixlore.dev>
In-Reply-To: <45751@nixpkgs.nixlore.dev>
References: <45751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/45751#issuecomment-417257996
X-GitHub-Login: cawilliamson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Mic92 Ok so yes they do "kinda" have Wayland support (they announce it as Wayland support but I think it's really Xwayland support.) I believe what's happening here is:

- vmware.service needs access to udev in order to load the resolutionSet.so and resolutionKMS.so plugins respectively.
- It currently does not have this in the "environment" part of the service file so I guess I need to figure out how to add that!

I think simply adding dbus to the above will enable the plugin to load and the issue to be resolved. I think that plugin is not needed for Xorg but *is* needed for Wayland support.
