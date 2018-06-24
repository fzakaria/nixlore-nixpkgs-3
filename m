From: "nlvw" <nlvw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: (nixos-install & nixos-enter) Chroot cannot resolve dns names
Date: Sun, 24 Jun 2018 18:28:18 +0000
Message-ID: <39665.c399777011@nixpkgs.nixlore.dev>
In-Reply-To: <39665@nixpkgs.nixlore.dev>
References: <39665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39665#issuecomment-399777011
X-GitHub-Login: nlvw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jluttine After you mount the installation you can just run "nixos-install --no-root-passwd" again.  It will pull the configuration from whatever is already installed in the /mnt folder and just update it.

The core root of the problem for this ticket/issue is resolve.conf being generated incorrectly.  Just waiting for nixos-enter to be fixed in this regard for the ticket to be closed.
