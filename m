From: "jerith666" <jerith666@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] crashplan: refactor allowing local version bumping with overrideAttrs
Date: Sat, 17 Jun 2017 18:25:27 +0000
Message-ID: <26666.c309231803@nixpkgs.nixlore.dev>
In-Reply-To: <26666@nixpkgs.nixlore.dev>
References: <26666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26666#issuecomment-309231803
X-GitHub-Login: jerith666
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems simpler to do this by abandoning the `let ... in` and just moving the `version` and `rev` properties into the `mkDerviation rec`, as in my 2cb4b8fc701bc0a9f0f9cf6f4764cd199c0ec88d.  Does that allow the same sort of local overriding you're aiming for?
