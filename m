From: "Anton-Latukha" <Anton-Latukha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] services.emacs: fx: do not set EDITOR = [ ]
Date: Tue, 24 Sep 2019 17:08:36 +0000
Message-ID: <69318.c534655083@nixpkgs.nixlore.dev>
In-Reply-To: <69318@nixpkgs.nixlore.dev>
References: <69318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69318#issuecomment-534655083
X-GitHub-Login: Anton-Latukha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The proof that it evaluates at the runtime - is that `mkIf` logically is equivalent to `optional`, but solves 64b4a24. And other proof, as seen above, REPL does not evaluated into a single value the `_type = if` set, but the code treated as it does, and results into the setting value to `EDITOR`.
