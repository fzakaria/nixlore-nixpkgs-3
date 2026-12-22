From: "Sander-Mirck" <Sander-Mirck@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grimmory: put kepubify and ffprobe on PATH
Date: Tue, 22 Dec 2026 20:57:59 +0000
Message-ID: <606093.c7967433155@nixpkgs.nixlore.dev>
In-Reply-To: <606093@nixpkgs.nixlore.dev>
References: <606093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606093#issuecomment-7967433155
X-GitHub-Login: Sander-Mirck
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don't see how grimmory is usable as a standalone CLI, it starts a web service and really would need to be used through something like our nixos module.
> 
> They don't need to be in buildInputs to be in the closure if we're using the wrapper. Only if the service actually needs the libraries, which is doubtful given you're trying to add them to the PATH, would they need to be in buildInputs.

True, the wrapper references would be enough for that.

I left `buildInputs` alone because it also feeds `LD_LIBRARY_PATH` and `java.library.path` through `makeLibraryPath`. Changing that feels like a separate cleanup to me, happy to do it if kraftnix prefers.

Keeping the PATH in the wrapper instead of only in the module mostly so it also works when started outside the NixOS service, e.g. with `nix run` or a user service.
