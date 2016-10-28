From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] top-level: Preserve config and other arguments when recurring, while preventing information leak
Date: Fri, 28 Oct 2016 17:12:16 +0000
Message-ID: <19940.c256976154@nixpkgs.nixlore.dev>
In-Reply-To: <19940@nixpkgs.nixlore.dev>
References: <19940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19940#issuecomment-256976154
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@DavidEGrayson Thanks for the review and enthusiasm!

>  It looks like you are forgetting to pass `noSysDirs` to `top-level/stdenv.nix` when you import it in `top-level/default.nix`.

Huh? That file doesn't use it. `mkPackages` is the only way that stdenvs build phases, and that argument is either re-inferred, or closed over `mkPackages` if it is manually specified. 

> I think that top-level/stdenv.nix doesn't need both pkgs and mkPackages arguments. The one place where it uses pkgs can be replaced by mkPackages {}, which should be totally equivalent.

It is slightly faster to not rebuild pkgs. Later in my original PR, I remove the need for `pkgs` altogether.

> This is just my personal taste, but I think the 9-line comment in top-level/default.nix for a one-line function is excessive. Since the comment is entirely about comparing the old design to the new design and justifying why the new design is OK, I would move all of it to a commit message.

After I'm all done rewriting this stuff, I plan on making a new manual section "tying nixpkgs together" or something like that. I'll probably move/rewrite the comment there then.
