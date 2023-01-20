From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_stage-1.nix_/_mktemp:_failed_to_create_directory_via_templa?= =?utf-8?q?te_=E2=80=98initrd-secrets.XXXXXXXXXX=E2=80=99:_Read-only_file_?= =?utf-8?q?system?=
Date: Fri, 20 Jan 2023 18:07:21 +0000
Message-ID: <73404.c1398756625@nixpkgs.nixlore.dev>
In-Reply-To: <73404@nixpkgs.nixlore.dev>
References: <73404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/73404#issuecomment-1398756625
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On unstable the remaining issue has been fixed: so, you can finally install NixOS with relative paths in `boot.initrd.secrets`.
Once booted into the system, running `nixos-rebuild`s will warn that the first generation refers to `/mnt/...` that no longer exists, but the command will succeed anyway. It's a bit unfortunate but fixing this properly would require a major redesign of this system.
