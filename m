From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] wrapPythonProgram: use site.addsitedir instead of PYTHONPATH
Date: Fri, 16 Sep 2016 15:50:38 +0000
Message-ID: <17749.c247636440@nixpkgs.nixlore.dev>
In-Reply-To: <17749@nixpkgs.nixlore.dev>
References: <17749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17749#issuecomment-247636440
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sadly I don't think so (this doesn't affect `nix-shell`). However, in case of `tox` I think we can wrap it to unset `PYTHONPATH`. Because now it has all the dependencies patched in it should work -- I'm not sure this won't break any usecases though.
