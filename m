From: "wmertens" <wmertens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] sublime3: make sublime text work with pkexec and gksudo
Date: Fri, 23 Oct 2015 19:07:33 +0000
Message-ID: <10517.c150665590@nixpkgs.nixlore.dev>
In-Reply-To: <10517@nixpkgs.nixlore.dev>
References: <10517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10517#issuecomment-150665590
X-GitHub-Login: wmertens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

LGTM, but why not rewrite the paths in binary like cp?

Note that I use Atom now, so if you would like to set yourself as
maintainer that would be great…

On Wed, Oct 21, 2015, 18:43 Demin Dmitriy notifications@github.com wrote:

> When sublime doesn't have rights to write a file, it asks for root rights
> by calling
> /usr/bin/pkexec /bin/cp TMP_FILE FILE.
> (it also attempts to call gksudo, but we don't have gksudo in nixpkgs)
> Paths /usr/bin/pkexec and /bin/cp are hardcoded in sublime_text binary.
> /bin/cp can be simply replaced by cp in binary itself (and padded with
> necessary amount of zero bytes), but to deal with /usr/bin/pkexec we have
> to use LD_PRELOAD trick to intercept glibc calls.
> 
> Tested it locally with system="i686-linux" and system="x86_64-linux".
> 
> ## cc @wmertens https://github.com/wmertens.
> 
> You can view, comment on, or merge this pull request online at:
> 
>   https://github.com/NixOS/nixpkgs/pull/10517
> Commit Summary
> - sublime3: fixed pkexec paths
> 
> File Changes
> - _M_ pkgs/applications/editors/sublime3/default.nix
>   https://github.com/NixOS/nixpkgs/pull/10517/files#diff-0 (10)
> - _M_ pkgs/build-support/libredirect/libredirect.c
>   https://github.com/NixOS/nixpkgs/pull/10517/files#diff-1 (21)
> 
> Patch Links:
> - https://github.com/NixOS/nixpkgs/pull/10517.patch
> - https://github.com/NixOS/nixpkgs/pull/10517.diff
> 
> —
> Reply to this email directly or view it on GitHub
> https://github.com/NixOS/nixpkgs/pull/10517.
> 
> ## 

Wout.
(typed on mobile, excuse terseness)
