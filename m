From: "kamilchm" <kamilchm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Gogs: init at 20160304-d57a2b9
Date: Fri, 29 Jul 2016 16:21:03 +0000
Message-ID: <13566.c236225639@nixpkgs.nixlore.dev>
In-Reply-To: <13566@nixpkgs.nixlore.dev>
References: <13566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13566#issuecomment-236225639
X-GitHub-Login: kamilchm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think it's related to https://github.com/NixOS/nix/issues/494
It could be a lot easier to debug with https://github.com/NixOS/nix/pull/925
It builds fine for me when I remove the `ln` so I suspect that you can't do `wrapProgram` in `$bin` output when the wrapper needs anything from `$out` output.
I would try to install data files into a separate output and link it then from `$bin`
