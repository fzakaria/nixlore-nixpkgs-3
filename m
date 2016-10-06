From: "reinhardt" <reinhardt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: SSH X forwarding broken
Date: Thu, 06 Oct 2016 06:06:08 +0000
Message-ID: <19246.c251874880@nixpkgs.nixlore.dev>
In-Reply-To: <19246@nixpkgs.nixlore.dev>
References: <19246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19246#issuecomment-251874880
X-GitHub-Login: reinhardt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FTR, I don't get an error from `nix-rebuild switch` when setting `programs.ssh.setXAuthLocation`, but it doesn't solve the original problem either.

EDIT: Sorry, I do get the error when combining setXAuthLocation and forwardX11. But I don't usually set forwardX11 in the nixos config; what I do is set X forwarding per host in .ssh/config.
...or do I need both? I tried with `programs.ssh.setXAuthLocation` and `services.openssh.forwardX11` just now and the error seems to be gone, actually.
