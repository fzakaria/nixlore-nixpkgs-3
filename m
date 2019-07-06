From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Systemd confinement tries to create /usr directory and logs an error
Date: Sat, 06 Jul 2019 21:28:55 +0000
Message-ID: <64392.c508954815@nixpkgs.nixlore.dev>
In-Reply-To: <64392@nixpkgs.nixlore.dev>
References: <64392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/64392#issuecomment-508954815
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@aszlig do you think it would make sense to have `/usr/bin/env` in the sandbox, just like `/bin/sh`?  

However, when we add it, I think the above code will then instead try to make a `bin` directory and fail (it will try to symlink `/bin` to `/usr/bin` when `/usr/bin` is present) or create a `var` directory and fail.   So it seems we should just patch this code out of systemd.
