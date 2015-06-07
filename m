From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Include sound samples in Dirt output
Date: Sun, 07 Jun 2015 05:53:55 +0000
Message-ID: <8179.c109699814@nixpkgs.nixlore.dev>
In-Reply-To: <8179@nixpkgs.nixlore.dev>
References: <8179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8179#issuecomment-109699814
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

IMHO the main point of using splitting (either via multiple-output derviation or separately-built derivations) is to cover cases where often one doesn't need/want all that is produced, e.g. if it's meaningful to install the program without samples or samples without program.

If you split+patch binaries like this, you _always_ get samples with the program (like before splitting), but now you can use samples without the program.
