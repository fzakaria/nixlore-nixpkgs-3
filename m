From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openssl: Fix Windows cross compilation
Date: Mon, 21 Oct 2019 07:00:48 +0000
Message-ID: <68398.c544377278@nixpkgs.nixlore.dev>
In-Reply-To: <68398@nixpkgs.nixlore.dev>
References: <68398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68398#issuecomment-544377278
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could we just delete `c_rehash`, or replace `BuildPackages.perl` with an executable that always returns false?

Each of those keeps build time Perl out of the run time closure, which is a good.
