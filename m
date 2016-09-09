From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: darwin: problem with chmod from coreutils-8.25
Date: Fri, 09 Sep 2016 19:37:52 +0000
Message-ID: <18471.c246017266@nixpkgs.nixlore.dev>
In-Reply-To: <18471@nixpkgs.nixlore.dev>
References: <18471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18471#issuecomment-246017266
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, I just recently killed the compatibility with 10.9 because it was a pain to maintain and Mac users are infamous for keeping their machines constantly up to date. See https://github.com/NixOS/nixpkgs/commit/948b7f23bbc42a87e66a473c5c4543cfa5a03da7 for the offending commit and part of the motivation. Might be worth creating a ticket saying "Nix on Darwin no longer supports 10.9" or posting to the mailing list. Basically, as long as I'm the only one maintaining the stdenv on Darwin, with limited time I can't really invest in keeping compatibility with old versions of OSX. If someone wants to pick that up, or present evidence that I'm cutting out a ton of users by doing this, then that'd be helpful.
