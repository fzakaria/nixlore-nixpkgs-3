From: "talyz" <talyz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] amazon-image.nix: Resolve failure to include resize2fs
Date: Fri, 15 Mar 2019 16:56:57 +0000
Message-ID: <57633.c473364039@nixpkgs.nixlore.dev>
In-Reply-To: <57633@nixpkgs.nixlore.dev>
References: <57633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57633#issuecomment-473364039
X-GitHub-Login: talyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`fsType = config.fileSystems."/".fsType;` would also work, but only ext4 is supported by make-disk-image.nix when partitionTableType is "legacy"...
