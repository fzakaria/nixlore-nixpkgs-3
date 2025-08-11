From: "hcsch" <hcsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Creating home happens before /home is mounted
Date: Mon, 11 Aug 2025 01:23:34 +0000
Message-ID: <6481.c3173051476@nixpkgs.nixlore.dev>
In-Reply-To: <6481@nixpkgs.nixlore.dev>
References: <6481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6481#issuecomment-3173051476
X-GitHub-Login: hcsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've also stumbled across this issue in trying to build an sdImage with a tmpfs root with impermanence. On first boot the persistent `/home` contains no user directories, as they were created in the tmpfs before the persistent location was mounted over it. See https://github.com/nix-community/impermanence/issues/276.
