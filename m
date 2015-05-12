From: "wkennington" <wkennington@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: stdenv: Errors in hooks (such as postUnpack) get ignored
Date: Tue, 12 May 2015 16:52:43 +0000
Message-ID: <7524.c101346304@nixpkgs.nixlore.dev>
In-Reply-To: <7524@nixpkgs.nixlore.dev>
References: <7524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7524#issuecomment-101346304
X-GitHub-Login: wkennington
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe it's time for a better programming language in the stdenv? There is
always awk which we have :).

On Tue, May 12, 2015, 09:40 Eelco Dolstra notifications@github.com wrote:

> runHook is easy to fix, I'll push a fix soon.
> 
> However, the runOneHook case is basically unfixable. We can't run the
> hook in an if because that will disable -e, and we can't execute it
> outside of an if because that will cause the shell to exit. Executing in
> a subshell is not really an option because the assumption has always been
> that hooks run in the same shell (e.g. variables set by a hook should be
> visible outside). Though maybe we should just specify that certain hooks
> are executed in subshells.
> 
> Bash is a terrible, terrible programming language.
> 
> —
> Reply to this email directly or view it on GitHub
> https://github.com/NixOS/nixpkgs/issues/7524#issuecomment-101343625.
