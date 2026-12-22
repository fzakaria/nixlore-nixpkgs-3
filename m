From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grimmory: put kepubify and ffprobe on PATH
Date: Tue, 22 Dec 2026 21:02:36 +0000
Message-ID: <606093.c7967576786@nixpkgs.nixlore.dev>
In-Reply-To: <606093@nixpkgs.nixlore.dev>
References: <606093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606093#issuecomment-7967576786
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If they're not needed in buildInputs, I'd say they're connected to your change and should be cleaned up now.

I'm skeptical that there are users who want to nix run this, or craft their own user service. I won't block on moving it to the module, but that seems the better place for me. It avoids having to rebuild grimmory (unnecessarily since they're runtime) when either of those packages change.
