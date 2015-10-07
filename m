From: "Ptival" <Ptival@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Atom plugin cannot find shared libraries
Date: Wed, 07 Oct 2015 03:46:22 +0000
Message-ID: <10172.c146070512@nixpkgs.nixlore.dev>
In-Reply-To: <10172@nixpkgs.nixlore.dev>
References: <10172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10172#issuecomment-146070512
X-GitHub-Login: Ptival
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For anyone with this issue, as a temporary workaround, one can disable asynchronous processing in atom-typescript by editing `debugSync` to `true` in `lib/worker/debug.ts`.

This makes the plugin usable, but it would still be interesting to fix the spawning environment so that it is properly nix-wrapped.
