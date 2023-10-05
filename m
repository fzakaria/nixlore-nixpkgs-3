From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: error: while setting up the build environment: getting attributes of path '/etc/hosts': Permission denied
Date: Thu, 05 Oct 2023 23:44:51 +0000
Message-ID: <41651.c1749800723@nixpkgs.nixlore.dev>
In-Reply-To: <41651@nixpkgs.nixlore.dev>
References: <41651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/41651#issuecomment-1749800723
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ran into this error when running `nixos-install` on a new SSD from an already established nixos install. The issue was that I was using `su` , using `sudo -i` seems to not cause issues.

More context: nix daemon was refrencing paths from `/run/user/$UID` which was the cause of the issue.
