From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build timestamp leaks into ISO installation images
Date: Thu, 05 Dec 2019 08:12:33 +0000
Message-ID: <74944.c562019689@nixpkgs.nixlore.dev>
In-Reply-To: <74944@nixpkgs.nixlore.dev>
References: <74944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/74944#issuecomment-562019689
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looking closer it seems like xorriso should already be following `-iso_nowtime`/`SOURCE_DATE_EPOCH` here (`libisofs/tree.c:90`), that might be the next thing to look into.
