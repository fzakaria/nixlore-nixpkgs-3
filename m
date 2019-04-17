From: "delroth" <delroth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libgpg-error: Enable Aarch32 support for musl
Date: Wed, 17 Apr 2019 02:38:09 +0000
Message-ID: <51013.c483914834@nixpkgs.nixlore.dev>
In-Reply-To: <51013@nixpkgs.nixlore.dev>
References: <51013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51013#issuecomment-483914834
X-GitHub-Login: delroth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't believe this change ever worked after you switched cp -> ln. The symlinks are broken because the directory name is repeated in the symlink source (compare the x86_64 command vs. aarch32 command).
