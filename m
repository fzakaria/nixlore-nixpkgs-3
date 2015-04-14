From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Configure NixOS from EC2 user-data
Date: Tue, 14 Apr 2015 12:47:12 +0000
Message-ID: <7370.c92802857@nixpkgs.nixlore.dev>
In-Reply-To: <7370@nixpkgs.nixlore.dev>
References: <7370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7370#issuecomment-92802857
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

How about this:
- The script reads the user data, filters out any line starting with '#' or `SSH_HOST_*:`, and if the result is non-empty, writes the user data to `/etc/nixos/configuration.nix` (or wherever) and runs nixos-rebuild. If the result is empty, it does nothing.
- In the future, NixOps prefixes any user data with '#' (e.g. `# SSH_HOST_DSA_KEY: ...`) so it doesn't get confused with a Nix expression.
