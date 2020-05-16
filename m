From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] WIP agda: Add libraries semi-automatically from package-index
Date: Sat, 16 May 2020 15:28:51 +0000
Message-ID: <87903.c629663465@nixpkgs.nixlore.dev>
In-Reply-To: <87903@nixpkgs.nixlore.dev>
References: <87903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87903#issuecomment-629663465
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You can't `import`, `readFile`, `readDir`, ... the result of a derivation (such as `fetchTarball`) in nixpkgs; that's called (somewhat inaccurately) *import-from-derivation* and Hydra forbids it. It leads to builds happening at evaluation time, whereas otherwise in the Nix model they're separate: Nix code is evaluated to produce a derivation which is then built.

Basically, you'll have to adopt the approach @alexarice suggested: write a script (possibly in Nix) to fetch the tarball and process its contents, but check the generated code into nixpkgs.
