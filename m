From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: staging: fetchurl failures
Date: Thu, 20 Jul 2017 12:55:06 +0000
Message-ID: <27406.c316694059@nixpkgs.nixlore.dev>
In-Reply-To: <27406@nixpkgs.nixlore.dev>
References: <27406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27406#issuecomment-316694059
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have bisected the problem down to
```
commit 5d4efb2c816d2143f29cad8153faad1686557b2a
Author: John Ericson <John.Ericson@Obsidian.Systems>
Date:   Tue Jul 11 20:23:06 2017 -0400

    stdenv-setup: Misc improvements as directed by ShellCheck
    
    I took some liberties with the flags-echoing code to make it more
    concise and correct. Also, a few warnings in findInputs and friends I
    skipped because I am going to rewrite those anyways.
    
    Thanks @grahamc for telling me about this great linter!
```
Bisecting this is particularly difficult; you must disable substitutes (`build-use-substitutes = false`) and collect garbage between each run because the results are fixed-output.
