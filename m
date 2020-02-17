From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetchcargo: use flat tar.gz file for vendored src instead of recursive hash dir
Date: Mon, 17 Feb 2020 19:42:13 +0000
Message-ID: <78501.c587134143@nixpkgs.nixlore.dev>
In-Reply-To: <78501@nixpkgs.nixlore.dev>
References: <78501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78501#issuecomment-587134143
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

one way to force the source name is to use `builtins.path` like this: `src = builtins.path { name = "source"; path = ./.; }`
