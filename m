From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib: Make escapeShellArg more robust
Date: Mon, 20 Jun 2016 22:48:50 +0000
Message-ID: <16377.c227293150@nixpkgs.nixlore.dev>
In-Reply-To: <16377@nixpkgs.nixlore.dev>
References: <16377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16377#issuecomment-227293150
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for looking into this @aszlig. I like the simplicity of the "best" implementation. In direnv I use a more complex heuristic which might be a bit too crazy: https://github.com/direnv/direnv/blob/master/shell_bash.go#L81

Do you know in bash what the difference is between the single quote escape and the one prefixed by a dollar? `'foo'` vs `$'foo'`
