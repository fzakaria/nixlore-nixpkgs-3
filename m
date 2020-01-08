From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: chromedriver can't start chromium due to mode
Date: Wed, 08 Jan 2020 22:00:33 +0000
Message-ID: <77338.c572277661@nixpkgs.nixlore.dev>
In-Reply-To: <77338@nixpkgs.nixlore.dev>
References: <77338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/77338#issuecomment-572277661
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We don't allow suid in the nix store for security reasons. You can either:

- Run chromedriver as sudo.
- Make a wrapper around __chromium-suid-sandbox with suid set.
- Enable unpriveleged namespace in your distro using something like `sysctl kernel.unprivileged_userns_clone=1`.
