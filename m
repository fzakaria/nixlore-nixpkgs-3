From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nix-daemon: Add CPU and IO weight options
Date: Sun, 11 Jun 2017 19:10:22 +0000
Message-ID: <26520.c307649904@nixpkgs.nixlore.dev>
In-Reply-To: <26520@nixpkgs.nixlore.dev>
References: <26520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26520#issuecomment-307649904
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fwiw the nix daemon should be prioritized like a user facing application, because indeed for operations like`nix-shell` it _is_ a user facing. I set the process priority too low on macOS and found my nix-shell would take 5 minutes to execute, compared to just seconds before. Somewhere in the middle is probably best.
