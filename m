From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] wrapPythonProgram: use site.addsitedir instead of PYTHONPATH
Date: Wed, 17 Aug 2016 03:35:51 +0000
Message-ID: <17749.c240304996@nixpkgs.nixlore.dev>
In-Reply-To: <17749@nixpkgs.nixlore.dev>
References: <17749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17749#issuecomment-240304996
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Pheew. Gajim was not so easy I hoped. This patchset finally fixes it and also fixes https://github.com/NixOS/nixpkgs/issues/16133:
- We now use `site.addsitedir` instead of `sys.path` -- with this, `.pth` files are correctly resolved;
- I have fixed Sed expression to properly handle Gajim and also scfbuild;
- `wrapPythonProgram` has been split and used for Gajim instead of custom `PYTHONPATH` prefixing.
