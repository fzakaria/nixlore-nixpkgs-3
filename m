From: "clayt0nk" <clayt0nk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-minimal-17.09 fails to boot from USB
Date: Sat, 11 Aug 2018 10:28:58 +0000
Message-ID: <38116.c412266439@nixpkgs.nixlore.dev>
In-Reply-To: <38116@nixpkgs.nixlore.dev>
References: <38116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/38116#issuecomment-412266439
X-GitHub-Login: clayt0nk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@twashing  Literally, in a terminal, execute a "sync" command. It seems modern hard disks and their drivers do a lot of caching, so dd may have exited, but some of what it just "wrote" still lingers in the cache and has not actually made it onto the disk. If you pull the USB out before that cache is written out, the result is corruption. The sync command simply causes all disk caches to be flushed immediately. When it returns, you should be good to pull out the stick.
