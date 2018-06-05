From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Point nix at curl 7.59.0
Date: Tue, 05 Jun 2018 23:27:50 +0000
Message-ID: <41452.c394892268@nixpkgs.nixlore.dev>
In-Reply-To: <41452@nixpkgs.nixlore.dev>
References: <41452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41452#issuecomment-394892268
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Related upstream issue: https://github.com/curl/curl/issues/2636#issuecomment-394859741

Which at least partially matches what I discovered/reported above regarding our use being considered the issue. (we tell `curl_mult_wait` to sleep up to 10sec).

Not sure what the best alternative is, one approach I was exploring is to use a timeout of 100ms whenever we have active requests, and increase the amount (to 10s or whatever) if literally all we're doing is polling on our wakeup pipe.  I'm tackling other issues which made this less obviously a "win" but it might do the trick for most folks?

(relevant code in Nix, FWIW: https://github.com/NixOS/nix/blob/4ac4f675df3da01b6d814cd328dd3219dd472ac9/src/libstore/download.cc#L482)
