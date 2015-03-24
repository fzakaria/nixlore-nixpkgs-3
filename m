From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Support sensible NixOS-on-EC2 startup from userdata
Date: Tue, 24 Mar 2015 23:23:06 +0000
Message-ID: <6662.c85737996@nixpkgs.nixlore.dev>
In-Reply-To: <6662@nixpkgs.nixlore.dev>
References: <6662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6662#issuecomment-85737996
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> And automatic modification of manually maintained configuration files is generally tricky, what if you have multiple tools doing this and they step on each other, and your injection almost certainly will be ad-hoc.

I'm not sure what you mean about automatic modification of manual config, either. This is a freshly booted AMI with user-data specifying what people want to run on it. My goal is just to have the system match what the user-data asks for and do so on an ongoing basis (so if someone logs into the system and types `nixos-rebuild switch`, the config shouldn't change from what got set at first boot unless someone changed `configuration.nix`)

In effect, I want my boot-from-user-data to act like a (quick) brand new installation of NixOS. It doesn't seem that conceptually weird or counterintuitive, and I don't know how I could be getting conflicts with user-modified config with what I described.
