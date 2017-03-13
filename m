From: "WilliButz" <WilliButz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spotify: get source via https instead of plain http
Date: Mon, 13 Mar 2017 19:33:26 +0000
Message-ID: <23840.c286218261@nixpkgs.nixlore.dev>
In-Reply-To: <23840@nixpkgs.nixlore.dev>
References: <23840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23840#issuecomment-286218261
X-GitHub-Login: WilliButz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@copumpkin @Mic92 seems like `nix-prefetch-url` does indeed verify certificates:

for example trying to get the hash of the `index.html` of the following domains gives a corresponding certificate related error:

`nix-prefetch-url https://untrusted-root.badssl.com/index.html
downloading ‘https://untrusted-root.badssl.com/index.html’... [0/0 KiB, 0.0 KiB/s]
error: unable to download ‘https://untrusted-root.badssl.com/index.html’: Peer certificate cannot be authenticated with given CA certificates (60)`

`nix-prefetch-url https://self-signed.badssl.com/index.html
downloading ‘https://self-signed.badssl.com/index.html’... [0/0 KiB, 0.0 KiB/s]
error: unable to download ‘https://self-signed.badssl.com/index.html’: Peer certificate cannot be authenticated with given CA certificates (60)`
