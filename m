From: "gloaming" <gloaming@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Git package unnecessarily depends on GCC
Date: Sat, 06 Jul 2019 17:37:16 +0000
Message-ID: <64350.c508942514@nixpkgs.nixlore.dev>
In-Reply-To: <64350@nixpkgs.nixlore.dev>
References: <64350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/64350#issuecomment-508942514
X-GitHub-Login: gloaming
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nice! Yes, I saw that `strip`,`lld`, and `nm` barfed on it but I thought it was some kind of linker error - didn't realise it was getting mutilated!

That `postInstall` script is horrendous. I take it you intend to make it check the files are actually scripts first - this could easily happen again with a different `git` command, plus it wastes disk space :)
