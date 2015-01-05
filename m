From: "oconnorr" <oconnorr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] GCE updates to ntp server and to fetch all ssh keys
Date: Mon, 05 Jan 2015 18:46:21 +0000
Message-ID: <5515.c68754835@nixpkgs.nixlore.dev>
In-Reply-To: <5515@nixpkgs.nixlore.dev>
References: <5515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5515#issuecomment-68754835
X-GitHub-Login: oconnorr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `config.services.openssh.hostKeys` states the names of the files that will appear in the sshd config, but not the contents of the files.  The preStart of the sshd service will create these files if they don't exist https://github.com/NixOS/nixpkgs/blob/2249474632c882628eedc52183ff7a3691120e23/nixos/modules/services/networking/ssh/sshd.nix#L328.  For cloud services, as Phreedom pointed out to me, one prefers to install a unique known host key rather than generate a random one during the first boot.
