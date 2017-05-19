From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] swap: change randomEncryption to plainOpen
Date: Fri, 19 May 2017 05:57:55 +0000
Message-ID: <25900.c302615918@nixpkgs.nixlore.dev>
In-Reply-To: <25900@nixpkgs.nixlore.dev>
References: <25900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25900#issuecomment-302615918
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just to sum it up:

- luksFormat needs at least 2 seconds to hash the password (see `cryptsetup --help` for `--iter-time`, default is 2 seconds), plainOpen does not
- plainOpen uses absolutely no header, therefore the whole space of the partition is used for swap
- using `/dev/urandom` as password is much better than a static pasword, even in the luks method the luks header was removed and therefore the master key lost forever
- luks defaults to `aes-xts-plain64`, plain defaults to `aes-cbc-essiv:sha256`  
  But I'm thinking about to add a new config option to let the users modify this, because I personally like Serpent and Twofish more than AES. Also on some low-end devices Serpent and Twofish can be faster than AES, which is nice-to-have for swap. Just try `cryptsetup benchmark`
