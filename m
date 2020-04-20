From: "ArdaXi" <ArdaXi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/jitsi-meet: init
Date: Mon, 20 Apr 2020 06:22:40 +0000
Message-ID: <82920.c616336541@nixpkgs.nixlore.dev>
In-Reply-To: <82920@nixpkgs.nixlore.dev>
References: <82920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82920#issuecomment-616336541
X-GitHub-Login: ArdaXi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mmilata I think that first it would help to have the videobridge split out into a separate module. The Jitsi team recommends (if you end up supporting more than a few conferences at a time) to run prosody/jicofo/nginx on one machine, and have the jvb run on a group of VMs where you can spin up more if one ends up using a certain amount of network bandwidth. This already helps because the jvb is the only really network-intensive bit of the setup.

My motivation for having some kind of `extraJs` attr or something would be to not have to reinvent the wheel with the config handling that's here already.

I recognise that this is certainly not needed to get this in right now. I would really rather see this merged ASAP. I would like to create a PR with what I have in mind for this afterwards.
