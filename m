From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] GitHub Actions: check editorconfig in PRs
Date: Mon, 18 May 2020 11:16:26 +0000
Message-ID: <87853.c630114531@nixpkgs.nixlore.dev>
In-Reply-To: <87853@nixpkgs.nixlore.dev>
References: <87853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87853#issuecomment-630114531
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > 20 concurrent jobs sounds fine to me. This check is quite fast. I don't think there would be a large backlog. We may have around 500 PRs a week which is should be well below the 20 jobs at the time limit.
> 
> Cool.
> 
> Having given this a bit more thought today, a concern I have is that we might end up having to disable it because people ~don't like~ _hate it_. What I would like to do is test this with reduced set of (hopefully non-controversial) rules first to see how well it works in this repo and how well it is tolerated.
> 
> After dropping all of the `indent_size` rules, this set currently has about 2350 errors across a similar number of files. ~2000 are `trim_trailing_whitespace` and the others are `end_of_line` / `insert_final_newline`.
> 
> I think as these are easy to fix and that they would also be the most common type of error to be caught by this check, they should make a reasonable test of how viable this is.
> 
> If this doesn't cause too many waves I can start on the clean up and we can enable the other rules.
> 
> ```ini
> # EditorConfig configuration for nixpkgs
> # http://EditorConfig.org
> 
> # Top-most EditorConfig file
> root = true
> 
> # Unix-style newlines with a newline ending every file, utf-8 charset
> [*]
> end_of_line = lf
> insert_final_newline = true
> trim_trailing_whitespace = true
> charset = utf-8
> 
> # Ignore diffs/patches
> [*.{diff,patch}]
> end_of_line = ignore
> insert_final_newline = ignore
> trim_trailing_whitespace = ignore
> 
> # see https://nixos.org/nixpkgs/manual/#chap-conventions
> 
> # Match nix/perl/python/ruby/shell/docbook files, set indent to spaces
> [*.{nix,pl,py,rb,sh,xml}]
> indent_style = space
> ```

Is there a way to differentiate between warnings and hart failures? This way people might not introduce new format inconsistencies but the CI does not fail for existing code. Otherwise the approach sounds reasonable.
