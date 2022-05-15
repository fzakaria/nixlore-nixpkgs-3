From: "Madouura" <Madouura@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fsck and mount systemd units fail on multidevice bcachefs filesystem
Date: Sun, 15 May 2022 19:59:38 +0000
Message-ID: <72970.c1127014167@nixpkgs.nixlore.dev>
In-Reply-To: <72970@nixpkgs.nixlore.dev>
References: <72970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/72970#issuecomment-1127014167
X-GitHub-Login: Madouura
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>It looks like we do something special in stage-1 by manually splitting the devices to get them to work

AFAIK, this is not the case.
The only splitting done is to check each device in ``waitDevice`` separately, there is nothing altered beyond that one function.
