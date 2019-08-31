From: "disassembler" <disassembler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python uvloop libary: updating, 0.12.2 to 0.13.0
Date: Sat, 31 Aug 2019 10:08:26 +0000
Message-ID: <67735.c526818487@nixpkgs.nixlore.dev>
In-Reply-To: <67735@nixpkgs.nixlore.dev>
References: <67735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67735#issuecomment-526818487
X-GitHub-Login: disassembler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

you need to add `CoreServices, ApplicationServices` to the attribute set at the top passed in and `stdenv.lib.optionals stdenv.isDarwin [ CoreServices ApplicationServices ];` to `buildInputs`
