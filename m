From: "nickbeljaev" <nickbeljaev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] solvespace2x: init at 2.x
Date: Sat, 16 Dec 2017 13:52:39 +0000
Message-ID: <32651.c352184848@nixpkgs.nixlore.dev>
In-Reply-To: <32651@nixpkgs.nixlore.dev>
References: <32651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32651#issuecomment-352184848
X-GitHub-Login: nickbeljaev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Anybody can explained how add true sha256 affected on build, if set random sha256 got other error

output path ‘/nix/store/mhvj4g35pvfwls6nlxfk62kv90iax8xj-solvespace-b1d87bf’ has r:sha256 hash ‘160qam04pfrwkh9qskfmjkj01wrjwhl09xi6jjxi009yqg3cff9l’ when ‘1n7rppzc7y73bv7qi3yp7y2f4bppp2fip9hvf0sqks7wbjwf4qws’ was expected

Probably I make uncorrect script in hash part.

nix-prefetch-git out1
"url": "https://github.com/solvespace/solvespace",
"rev": "b1d87bf284b32e875c8edba592113e691ea10bcd",
"date": "2017-04-16T02:14:16+00:00",
"sha256": "1n7rppzc7y23bv7qi3yp7y2f4bppp2fip9hvf0sqks7wbjwf4qws",
"fetchSubmodules": true

nix-prefetch-git out2
  "url": "https://github.com/solvespace/solvespace.git",
  "rev": "b1d87bf284b32e875c8edba592113e691ea10bcd",
  "date": "2017-04-16T02:14:16+00:00",
  "sha256": "160qam04pfrwkh9qskfmjkj01wrjwhl09xi6jjxi009yqg3cff9l",
  "fetchSubmodules": true

I'm lost .git postfix... I'm sorry

Now work with sha256

As You advise
New pull req to release-17.09 or master?
What else needs to be corrected?
