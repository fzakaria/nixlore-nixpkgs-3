From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Remove newline in PS1
Date: Fri, 13 Sep 2019 17:31:41 +0000
Message-ID: <68599.c531325017@nixpkgs.nixlore.dev>
In-Reply-To: <68599@nixpkgs.nixlore.dev>
References: <68599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68599#issuecomment-531325017
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A non-newline-terminated command _does_ mess up the prompt if the prompt doesn't start with a newline. To see what I mean, try `printf " %.0s" $(seq $((COLUMNS - 5 )))`, and compare behaviour afterwards with a newline in the prompt and without.
