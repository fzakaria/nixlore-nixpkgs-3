From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] lsb-release: Fix/replace with a custom Bash script
Date: Tue, 30 Jul 2019 21:29:33 +0000
Message-ID: <64258.c516603220@nixpkgs.nixlore.dev>
In-Reply-To: <64258@nixpkgs.nixlore.dev>
References: <64258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64258#issuecomment-516603220
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If not I would merge this PR in a few days.

Unfortunately I was pretty busy and lost track of this PR...
I just ran the rebuilds and unfortunately this broke the build for `radiotray-ng`.
Turns out that the output wasn't backwards compatible if `/etc/os-release` is missing (e.g. in the Nix build sandbox).

I did try my best to make the output as backwards compatible as possible (at least without `/etc/os-release` as the current binary doesn't work correctly outside of the sandbox and is therefore a bad example).
If the rebuilds succeed I'll merge this PR - let's hope there won't be any problematic regressions... (but in that case we should still be able to modify the script accordingly).

Unfortunately the code isn't really nice anymore but I guess it'll have to do for now... (we can still refactor it later if it works as intended). Also: We might want to change the default values if we're in a Nix build sandbox to increase the usefulness of the new script (currently it only helps at run-time).
