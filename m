From: "shlevy" <shlevy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fetchzip fails on darwin with "mv: Argument list too long"
Date: Wed, 27 Sep 2017 22:10:23 +0000
Message-ID: <27448.c332670322@nixpkgs.nixlore.dev>
In-Reply-To: <27448@nixpkgs.nixlore.dev>
References: <27448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27448#issuecomment-332670322
X-GitHub-Login: shlevy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You could write your own version of `all-cabal-hashes` that uses a modified `fetchZip` to remove one of the bad files, but the only long term solution is to put your store on a case sensitive volume and disable the case hack (`use-case-hack = false` in nix.conf)
