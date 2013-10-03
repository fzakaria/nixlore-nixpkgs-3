From: "shlevy" <shlevy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Re-implement python-wrapper with buildEnv.
Date: Thu, 03 Oct 2013 19:15:34 +0000
Message-ID: <834.c25649492@nixpkgs.nixlore.dev>
In-Reply-To: <834@nixpkgs.nixlore.dev>
References: <834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/834#issuecomment-25649492
X-GitHub-Login: shlevy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So it turns out that buildEnv just symlinks `$out/bin` to `${python}/bin` since python is the only dependency with a `bin` directory, causing the problem. I'll fix it by unlinking `$out/bin` iff it's a symlink, but I'm not sure that's the best option here.
