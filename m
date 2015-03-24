From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Support sensible NixOS-on-EC2 startup from userdata
Date: Tue, 24 Mar 2015 22:21:01 +0000
Message-ID: <6662.c85717308@nixpkgs.nixlore.dev>
In-Reply-To: <6662@nixpkgs.nixlore.dev>
References: <6662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6662#issuecomment-85717308
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My current status is that I've amended the service in `ec2-data.nix` to inject a file imported from the default configuration.nix from user-data. It then populates the channel and runs `nixos-rebuild switch`. 

Unfortunately, I can't sensibly run `nixos-rebuild switch` inside a service, because doing so shuts down running services and thus kills itself mid-operation.

I'm at a bit of a loss as to how to make it work nicely. It might make sense to have everything happen during `boot.postBootCommands`, but I'm not sure if that'll cause other issues. Anyone have any ideas? @shlevy?
