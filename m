From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Specify Version of Package in Build Inputs
Date: Sat, 03 Mar 2018 23:49:06 +0000
Message-ID: <36266.c370189166@nixpkgs.nixlore.dev>
In-Reply-To: <36266@nixpkgs.nixlore.dev>
References: <36266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/36266#issuecomment-370189166
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>How about this: Why can't I just copy the [nix definition for sqlite](https://github.com/NixOS/nixpkgs/blob/700a717ce9dfaab521635db28fc696f18391e166/pkgs/development/libraries/sqlite/default.nix#L61) and import it in my default.nix?  If I can how is it done?

`let sqlite_pinned = (pkgs.callPackage ./sqlite.nix { }); in …` — unless you also want to specify some of its dependencies, too, in which case you need to pass them as parameters (inside the braces)
