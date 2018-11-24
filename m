From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mutt/neomutt: work around S/MIME issues with `application/pgp-encrypted`
Date: Sat, 24 Nov 2018 17:34:14 +0000
Message-ID: <50927.c441383260@nixpkgs.nixlore.dev>
In-Reply-To: <50927@nixpkgs.nixlore.dev>
References: <50927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50927#issuecomment-441383260
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Ma27 I believe `mime-types-9` is outdated.

I just packaged `mailcap` that provides a fresher `/etc/mime.types` in #50987
You could patch `mutt` and `neomutt` to use this file to be sure .asc files are seen as `text/plain` MIME types.
