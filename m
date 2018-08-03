From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] polkit: 0.113 -> 0.115
Date: Fri, 03 Aug 2018 09:56:58 +0000
Message-ID: <43127.c410206241@nixpkgs.nixlore.dev>
In-Reply-To: <43127@nixpkgs.nixlore.dev>
References: <43127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43127#issuecomment-410206241
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

x86_64-linux failure is in a dependency and unrelated to this PR (builds fine locally on this branch).

But we have an issue with darwin: Looks like `spidermonkey_17 -> spidermonkey_52` makes `polkit` unsupported on darwin.  @symphorien was it necessary to update this? 

(I find it rather weird that polkit depends on a javascript engine, see #8989 )
