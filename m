From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Change of acme certificate from simp_le to lego breaks workflow
Date: Tue, 07 Apr 2020 12:14:52 +0000
Message-ID: <84409.c610351462@nixpkgs.nixlore.dev>
In-Reply-To: <84409@nixpkgs.nixlore.dev>
References: <84409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/84409#issuecomment-610351462
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@rnhmjoj these are lego-internal details - you shouldn't need to ever access them from there manually. The script is taking care to copy them to the appropriate locations, with the right permissions.

@Mic92 These are all valid usecases for multiple certificates for the same domain, and I see this as a regression from 19.09.
I just think if we should apply something like https://github.com/Mic92/nixpkgs/commit/41f3375edccf6e28af09291da8b8d653dbf5b03b to nixpkgs, and get it backported to 20.03, so we avoid having another round of ssl certificate re-requests, as lego will re-request certs another time, due to the internally-changed `/var/lib/acme/.lego` paths.
