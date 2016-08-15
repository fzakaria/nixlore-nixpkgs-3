From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rox-filer: init at 2.11
Date: Mon, 15 Aug 2016 21:50:06 +0000
Message-ID: <17650.c239940352@nixpkgs.nixlore.dev>
In-Reply-To: <17650@nixpkgs.nixlore.dev>
References: <17650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17650#issuecomment-239940352
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@aklt `fetchFromGitHub` is a wrapper around `fetchzip`, it derives the hash from the archive's contents rather than the archive itself. You could use the `nix-prefetch-zip` helper to generate the hash. Then again, if you trust the connection to GitHub, you might as well use the hash in the warning message, like you did (it's not clear what you gain by prefetching if the connection is compromised to begin with, absent some other form of validation).
