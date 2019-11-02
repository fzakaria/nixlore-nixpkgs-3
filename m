From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] [19.09] firefox 70 (staging)
Date: Sat, 02 Nov 2019 09:46:06 +0000
Message-ID: <71714.c549028105@nixpkgs.nixlore.dev>
In-Reply-To: <71714@nixpkgs.nixlore.dev>
References: <71714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71714#issuecomment-549028105
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I reworked that a bit. The main difference is now that the `sqlite` update ended up in a new attribute that only firefox is consuming. I went forward with keeping the `nss` update since that is a minor bump and fixes things like static time execution of some algorithms so I consider that worthy.
Same story for rust-cbindgen. It is a minor update and the rebuilds it introduces are minor compared to those caused by nss.

For the next Firefox releases I plan on providing dedicated attributes or overrides for packages that need updating on the 19.09 branch.

Does this look better to you @FRidh ?
