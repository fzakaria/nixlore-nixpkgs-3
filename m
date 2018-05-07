From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fzf: fix vim plugin patch phase
Date: Mon, 07 May 2018 20:31:04 +0000
Message-ID: <40136.c387195651@nixpkgs.nixlore.dev>
In-Reply-To: <40136@nixpkgs.nixlore.dev>
References: <40136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40136#issuecomment-387195651
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Your change looks fine but there seems something else wrong with the install scripts (with or without this PR):  `$out/share/go/{pkg,src}` contain the full go source and build directory. Why should these be packaged?

Can you please check the build outputs (out, bin, man) to make sure their contents make sense.
