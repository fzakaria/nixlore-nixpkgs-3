From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.fluent-logger: init at 0.9.3 (#44236)
Date: Wed, 01 Aug 2018 04:01:25 +0000
Message-ID: <44270.c409442003@nixpkgs.nixlore.dev>
In-Reply-To: <44270@nixpkgs.nixlore.dev>
References: <44270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44270#issuecomment-409442003
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This broke eval because it expected `pythonPackages.python-forecastio` to exist.

Fixed by backporting ecac42bd87eb6882dec84ec97ae890c61008689e as 60fe648295f52fc640451262771146b22d1bfb40.

I haven't actually tested the packages involved, but at least it evals.
