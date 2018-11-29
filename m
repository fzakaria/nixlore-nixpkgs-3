From: "delroth" <delroth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: macOS: ranlib timestamp resolution bugs break parallel builds?
Date: Thu, 29 Nov 2018 10:59:15 +0000
Message-ID: <51221.c442792789@nixpkgs.nixlore.dev>
In-Reply-To: <51221@nixpkgs.nixlore.dev>
References: <51221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/51221#issuecomment-442792789
X-GitHub-Login: delroth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I wonder if we should just patch this in cctools' ranlib (using futimens/utimensat instead of utime when available). This is very broken and I'm guessing could lead to bad parallel builds across all packages.
