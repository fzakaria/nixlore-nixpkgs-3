From: "duhirsch" <duhirsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: warning: unable to download: HTTP error 200 (curl error: Timeout was reached);
Date: Thu, 18 Jul 2019 16:18:25 +0000
Message-ID: <65015.c512886009@nixpkgs.nixlore.dev>
In-Reply-To: <65015@nixpkgs.nixlore.dev>
References: <65015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/65015#issuecomment-512886009
X-GitHub-Login: duhirsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Europe/Germany
NixOS 19.03

Running "nixos-rebuild switch" gives me the same error.
Sometimes it's also 'error 9 while decompressing xz file', "error: unexpected end-of-file", or hash mismatches.
The "error 9 ..." seems to have been fixed by 
https://github.com/NixOS/nix/commit/53247d6b116905e7233b1efd6c14845e20d27442
Unfortunately there has not been a new release of nix which includes this commit.

I was able to reproduce this the last few days.
At the end of this discussion several people are having similar problems
https://discourse.nixos.org/t/the-nixos-cache-is-now-hosted-by-fastly/1061

At the moment the cache seems to be rather slow, sometimes it manages to use my full bandwidth but often it drops to ~500KB/s
