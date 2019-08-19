From: "lblasc" <lblasc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/60] glibc: 2.27 -> 2.30 WIP
Date: Mon, 19 Aug 2019 07:21:58 +0000
Message-ID: <66528.c522446005@nixpkgs.nixlore.dev>
In-Reply-To: <66528@nixpkgs.nixlore.dev>
References: <66528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66528#issuecomment-522446005
X-GitHub-Login: lblasc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat great work, thanks for looking into this.

* reverted back to LOCALE_ARCHIVE_2_27
* about dejagnu :) I forgot to mention that I have locally disabled some tests because I'm building in LXC container with apparmor enabled and this causes some tests to fail (like e2fsprogs), seems like dejagnu failing tests are not related to apparmor.
* I like the IDN approach you taken, I'm not the expert in NixOS bootstrapping but this patch looks ok to me.

About next steps, my suggestion is that we wait for fork and then go straight for 2.30. Until then we can run separate hydra jobset and fix things, I'm sure stuff will brake :)
