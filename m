From: "talyz" <talyz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] amazon-image.nix: Resolve failure to include resize2fs
Date: Fri, 15 Mar 2019 16:32:49 +0000
Message-ID: <57633.c473355350@nixpkgs.nixlore.dev>
In-Reply-To: <57633@nixpkgs.nixlore.dev>
References: <57633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57633#issuecomment-473355350
X-GitHub-Login: talyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, although not immediately obvious, the amazon images will always use ext4, since that is the default value of the "fsType" argument to make-disk-image.nix. It should probably be passed explicitly instead, though. I'll add that as well.
