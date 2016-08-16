From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] wrapPythonProgram: use site.addsitedir instead of PYTHONPATH
Date: Tue, 16 Aug 2016 19:04:57 +0000
Message-ID: <17749.c240204871@nixpkgs.nixlore.dev>
In-Reply-To: <17749@nixpkgs.nixlore.dev>
References: <17749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17749#issuecomment-240204871
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ironically this doesn't solve my own problem with `gajim` because it has custom code setting `PYTHONPATH`. I think of refactoring `wrap.sh` so that it can be called for individual Python files -- this would allow people to use this patcher in more ways, hopefully avoiding setting anything my themselves. To avoid two mass-rebuilds I'll try to do it this evening so that it can (hopefully) be merged simultaneously.
