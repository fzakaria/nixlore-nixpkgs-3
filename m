From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stern: Include bash & zsh completion support
Date: Sat, 03 Nov 2018 17:51:34 +0000
Message-ID: <49668.c435607596@nixpkgs.nixlore.dev>
In-Reply-To: <49668@nixpkgs.nixlore.dev>
References: <49668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49668#issuecomment-435607596
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sadly, it does break cross-compilation. I see two ways to fix it, either
 - don't generate completions when cross compiling
 - hardcode the completion scripts and turn the non-cross build into an equality test

The latter may or may not be feasible, depending on what's in the script. If the script defers most/all of the logic to the binary it should be fine.
