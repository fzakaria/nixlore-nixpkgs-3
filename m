From: "jokogr" <jokogr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Physical interface attached to openvswitch bridge is not brought up on boot (NixOS 17.09)
Date: Fri, 03 Nov 2017 08:43:04 +0000
Message-ID: <31070.c341646730@nixpkgs.nixlore.dev>
In-Reply-To: <31070@nixpkgs.nixlore.dev>
References: <31070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31070#issuecomment-341646730
X-GitHub-Login: jokogr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Have you tried setting the `networking.vswitches.<name>.interfaces` NixOS option [(Reference)](https://nixos.org/nixos/options.html#vswitch)?

I am not running openvswitch, but if I understand correctly, you have to make this setting to declare the physical network interfaces.

As for declaring everything, I guess your best shot would be `networking.vswitches`. Please report back your findings, I'm planning to use Open vSwitches, too :)
