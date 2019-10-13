From: "tkerber" <tkerber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] WIP: Sign systemd boot EFI images for secure booting.
Date: Sun, 13 Oct 2019 22:27:44 +0000
Message-ID: <53901.c541465790@nixpkgs.nixlore.dev>
In-Reply-To: <53901@nixpkgs.nixlore.dev>
References: <53901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53901#issuecomment-541465790
X-GitHub-Login: tkerber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm now testing this on my machines, and so far it's working perfectly.

One idea I did have to maybe make the process more straightforward is to by default have a location for the certificates and keys in `/var`, which a oneshot service populates if it does not exist (somewhat like how `letsencrypt` certificates are automatically requisitioned). That said, users would still need to know where to find certs, and how to install them in their BIOS, so I'm not sure if it's worth it.
