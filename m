From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Support sensible NixOS-on-EC2 startup from userdata
Date: Wed, 25 Mar 2015 18:34:09 +0000
Message-ID: <6662.c86162458@nixpkgs.nixlore.dev>
In-Reply-To: <6662@nixpkgs.nixlore.dev>
References: <6662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6662#issuecomment-86162458
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think the issue there is that the skip logic for `X-RestartIfChanged` (in `switch-to-configuration.pl`) is guarded behind checking if the path `my $prevUnitFile = "/etc/systemd/system/$baseUnit";` exists, and it doesn't exist yet at the point I'm running.
