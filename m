From: "lsix" <lsix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add checkbashisms package
Date: Thu, 19 Mar 2015 09:53:49 +0000
Message-ID: <6868.c83457358@nixpkgs.nixlore.dev>
In-Reply-To: <6868@nixpkgs.nixlore.dev>
References: <6868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6868#issuecomment-83457358
X-GitHub-Login: lsix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From the doc (I finally found the `nixpkgs` doc which is distinct from the `nix` doc itself) I thought this was automatically added as `perl` is an argument of the derivation.

After my tests, I found that the script was still refering the `/usr/bin/perl` binary.

I did not have a look at how the perl substitution magic happens, but is it possible that it is missed because the hedear file is `#! /usr/bin/perl` (with a ` `between`!`and`/`) ?
