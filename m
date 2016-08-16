From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] wrapPythonProgram: use site.addsitedir instead of PYTHONPATH
Date: Tue, 16 Aug 2016 15:16:41 +0000
Message-ID: <17749.c240134755@nixpkgs.nixlore.dev>
In-Reply-To: <17749@nixpkgs.nixlore.dev>
References: <17749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17749#issuecomment-240134755
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm, indeed, IPython is a special case. I'm now trying an [alternative patch](https://github.com/abbradar/nixpkgs/commit/727b71d7ff1f781212df56d28c5edbc9d2585069) which removes all meddling with `$PYTHONPATH` at all and instead inserts needed paths to `sys.path`. This gives us absence of dreaded `$PYTHONPATH` propagation while not disabling it completely. A downside is further complication of The Magical sed Expression. IPython seems to work with this.
