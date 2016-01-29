From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cannot use nix-env from regular user
Date: Fri, 29 Jan 2016 10:32:42 +0000
Message-ID: <12399.c176684330@nixpkgs.nixlore.dev>
In-Reply-To: <12399@nixpkgs.nixlore.dev>
References: <12399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12399#issuecomment-176684330
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I understand that using a login shell works around it, but this should really work without a login shell as well

That error has nothing to do with whether you're using a login shell or not. The issue is that your environment isn't set up properly and therefore your `nix-env` tries to access files directly instead of going through `nix-daemon`, like it should. You can probably remedy this issue by running "`source /etc/profile`".

Anyhow, when you log in as `root`, then you'll get an environment in which Nix can be run as `root`. It seems unrealistic to expect that you can switch to a different user without fixing your environment and have Nix still work properly like before.
