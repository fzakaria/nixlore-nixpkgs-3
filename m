From: "bennofs" <bennofs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] wrapPythonProgram: use site.addsitedir instead of PYTHONPATH
Date: Tue, 16 Aug 2016 12:09:36 +0000
Message-ID: <17749.c240083294@nixpkgs.nixlore.dev>
In-Reply-To: <17749@nixpkgs.nixlore.dev>
References: <17749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17749#issuecomment-240083294
X-GitHub-Login: bennofs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

100% agree with this patch. I didn't know it used `--prefix` before, that seems like madness to me! Python applications' PYTHONPATH should not depend on the environment they run in.  

People can still use PYTHONPATH, they just can't mix it with nix-built packages. I think this is similar to how we handle LD_LIBRARY_PATH, that also is not really supported for nix built packages (we don't override it, but I think there were some weird interactions).
