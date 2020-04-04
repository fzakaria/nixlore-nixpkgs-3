From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/postgresql: add statements option to replace the ensureDatabases and ensureUsers options
Date: Sat, 04 Apr 2020 14:28:26 +0000
Message-ID: <84146.c609036782@nixpkgs.nixlore.dev>
In-Reply-To: <84146@nixpkgs.nixlore.dev>
References: <84146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84146#issuecomment-609036782
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Random thought:

I don't speak SQL at all. The `ensureDatabase` option was nice because it enabled me not to lookup the right SQL syntax and also hid some differences between SQL dialects. Also note that you found it difficult to discover the right idempotent postgresql incantation--think about SQL noobs like me. My conclusion is that the casual user may be better off with a solution which does not involve setting the `statements` option themselves.
If you are to remove ensureDatabase because it does not fit all scenarios, is it possible to provide a function in `lib` for example which takes arguments like `ensureDatabase` and evaluates to the right value of the `statements` option ? This would only be limited to easy cases, like `ensureDatabase` today.
