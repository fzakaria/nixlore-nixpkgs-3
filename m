From: "Sander-Mirck" <Sander-Mirck@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grimmory: put kepubify and ffprobe on PATH
Date: Tue, 22 Dec 2026 20:45:06 +0000
Message-ID: <606093.c7967035934@nixpkgs.nixlore.dev>
In-Reply-To: <606093@nixpkgs.nixlore.dev>
References: <606093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606093#issuecomment-7967035934
X-GitHub-Login: Sander-Mirck
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Do they even need to be in `buildInputs` ? Do we even need them in the wrapper, or should they just be added to the nixos service's path?

They're already in `buildInputs` in the existing package, and I kept them there because the wrapper derives its `LD_LIBRARY_PATH` / `java.library.path` from `buildInputs`, and this also keeps them in the runtime closure.

I put them on `PATH` in the wrapper rather than only in the NixOS module so `grimmory` also works when run standalone. A module-only `path` would fix the service, but leave direct CLI use broken.
