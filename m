From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] hobbes: init at latest
Date: Thu, 12 Mar 2020 07:15:27 +0000
Message-ID: <79699.c598040821@nixpkgs.nixlore.dev>
In-Reply-To: <79699@nixpkgs.nixlore.dev>
References: <79699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79699#issuecomment-598040821
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes. If upstream intended this to build on darwin, then we mark this as broken there. I.e use `meta.broken = stdenv.isDarwin;`.

If upstream intended this to work only on Linux, you can use the `platforms` meta attribute.
