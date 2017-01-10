From: "DavidEGrayson" <DavidEGrayson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] add nix-prefetch-source
Date: Tue, 10 Jan 2017 18:57:43 +0000
Message-ID: <21734.c271664398@nixpkgs.nixlore.dev>
In-Reply-To: <21734@nixpkgs.nixlore.dev>
References: <21734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21734#issuecomment-271664398
X-GitHub-Login: DavidEGrayson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@timbertson mentions the "complexity of editing .nix files in place".  As someone who has made a tool to edit Nix files in place ([update-nix-fetchgit], along with @expipiplus1), I'd say it is actually not that complex.  The only thing you need to do when updating to the latest source version is to change certain strings in the file; you don't need to reorganize/refactor/reindent the Nix expression.  So you just need a parser that can parse Nix files and retain source location information (like [hnix]), then you need a thing that scans the parse tree for known patterns to find places where source code is being fetched (Haskell is great at pattern matching), and then you just need to replace the strings you found with their updated versions.

The advantage of updating things in place is that you don't need to have JSON files or restructure all the Nix expressions; you can mostly just work with the expressions we already have, which are more readable.  I agree with @edolstra's comment, though that was mostly about editing.  I think that it's nice to have fewer files to look at when you are trying to understand a Nix expression, regardless of whether you are editing it or not.  It's nice to just have one file that has both the version number of the program you are compiling and the instructions for compiling it.  Like most code, Nix expressions are probably read more than they are written, no?  So splitting up every Nix package into two separate pieces just to make life easier for developers of automated updater tools at the expense of readability doesn't seem like a good tradeoff.

Regarding this PR: I have not looked too carefully at it, but there are already a bunch of tools in nixpkgs for updating or prefretching source code and they don't have much cohesion, so adding another one to the mix does not seem too bad.  Just putting it in the repository does not force people to use it, or tell people that it's the recommended tool.

In summary, I am in favor of tools that provide in-place editing of Nix expressions and are written in high-level languages.  I don't think such a tool would need a huge development effort, so a difficult language like Haskell is OK.  And [update-nix-fetchgit] is a good example.

[update-nix-fetchgit]: https://github.com/expipiplus1/update-nix-fetchgit
[hnix]: https://hackage.haskell.org/package/hnix
