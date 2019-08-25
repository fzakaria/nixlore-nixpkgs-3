From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buildRustPackage: add verifyCargoDeps option
Date: Sun, 25 Aug 2019 12:12:09 +0000
Message-ID: <67387.c524625204@nixpkgs.nixlore.dev>
In-Reply-To: <67387@nixpkgs.nixlore.dev>
References: <67387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67387#issuecomment-524625204
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Good to know. I don't think this would be a major issue since the Cargo.lock is provided by upstream. So when updating the src hash, the cargoSha256 might also change, which seems reasonable to me.

This feature is mainly meant to be used outside of nixpkgs since comparing the lockfiles requires to use IFD.
