From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/lib/make-ext4-fs: fall back to resize2fs -M if exact resize fails
Date: Sun, 09 Feb 2020 19:34:15 +0000
Message-ID: <79368.c583883806@nixpkgs.nixlore.dev>
In-Reply-To: <79368@nixpkgs.nixlore.dev>
References: <79368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79368#issuecomment-583883806
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This increases the partition size from 2.0 GiB to 2.4GiB, but considering it only adds 1MiB to the final build artifact, it's not an issue. We were not targeting 2.0GiB to fit on a small SD card, but only for hydra.
