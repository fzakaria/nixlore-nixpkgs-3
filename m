From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nginx: do not run anything as root
Date: Sat, 04 Apr 2020 17:53:40 +0000
Message-ID: <56255.c609065845@nixpkgs.nixlore.dev>
In-Reply-To: <56255@nixpkgs.nixlore.dev>
References: <56255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56255#issuecomment-609065845
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@nh2 @sumnerevans  since 50d6e93dc8ce18c22f01989a92390ff21000191f,  there should be a `Z` line in `tmpfiles` that should chown `/var/spool/nginx` recursively to `cfg.user` / `cfg.group` - shouldn't nginx be able to create and update files in there with that?
