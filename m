From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libgcrypt: disable tests w/musl, seems to hang
Date: Mon, 18 Jun 2018 00:03:31 +0000
Message-ID: <42146.c397915414@nixpkgs.nixlore.dev>
In-Reply-To: <42146@nixpkgs.nixlore.dev>
References: <42146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42146#issuecomment-397915414
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, nevermind they seem to be trying to obtain a lock they already have, but aren't using a recursive lock?

Will investigate...
