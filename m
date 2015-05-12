From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: stdenv: Errors in hooks (such as postUnpack) get ignored
Date: Tue, 12 May 2015 16:40:00 +0000
Message-ID: <7524.c101343625@nixpkgs.nixlore.dev>
In-Reply-To: <7524@nixpkgs.nixlore.dev>
References: <7524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7524#issuecomment-101343625
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`runHook` is easy to fix, I'll push a fix soon.

However, the `runOneHook` case is basically unfixable. We can't run the hook in an `if` because that will disable `-e`, and we can't execute it outside of an `if` because that will cause the shell to exit. Executing in a subshell is not really an option because the assumption has always been that hooks run in the same shell (e.g. variables set by a hook should be visible outside). Though maybe we should just specify that certain hooks are executed in subshells.

Bash is a terrible, terrible programming language.
