From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] WIP: splitting packages into multiple outputs
Date: Sat, 02 Apr 2016 15:29:26 +0000
Message-ID: <7701.c204737630@nixpkgs.nixlore.dev>
In-Reply-To: <7701@nixpkgs.nixlore.dev>
References: <7701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7701#issuecomment-204737630
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's possible that bootstrap tools update also works around it. The "couldn't find gmp" -type problems are due to some strange linking problems against libgmp.a that I didn't fully understand. I could work around them by not forcing static libs in gcc dependencies or alternatively by disabling `--with-pic` in them. Downgrading binutils also solved these magically by itself.
