From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] mariadb: 10.4.12 -> 10.4.13
Date: Fri, 05 Jun 2020 13:22:59 +0000
Message-ID: <87878.c639477034@nixpkgs.nixlore.dev>
In-Reply-To: <87878@nixpkgs.nixlore.dev>
References: <87878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87878#issuecomment-639477034
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm a bit afraid of the test growing much larger and getting less readable - what do you think about refactoring this test to be a bit more dynamic, by passing in the specific mysql package under test as an argument, and instantiate it with all different flavours from `all-tests.nix` (similar to how we do with `login.nix` or `networkd.nix`)? 

We could still have some flavour-specifics as conditionals, but just avoid duplicating more and more code there.
