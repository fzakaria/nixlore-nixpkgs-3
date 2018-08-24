From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_Use_EnvironmentFile_instead_of_Environment_in_s?= =?utf-8?q?ystemd_units._Closes_#=E2=80=A6?=
Date: Fri, 24 Aug 2018 02:13:33 +0000
Message-ID: <23337.c415629735@nixpkgs.nixlore.dev>
In-Reply-To: <23337@nixpkgs.nixlore.dev>
References: <23337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23337#issuecomment-415629735
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Making rounds in the older PRs, this seems a worthwhile addition, what's left to do, if anything, before reviewing and then merging?

I ran the added test:

```
~/.../nixos/tests $ nix-build systemd-spill-to-environmentfile.nix
```

And everything ran fine, while running the same test on `nixpkgs-unstable` (without the fix from this patch) fails as expected

```
~/.../nixos/tests $ nix-build systemd-spill-to-environmentfile.nix
error: The value of the environment variable ‘LONGVAR’ in systemd service ‘long-env-unit.service’ is too long.
(use '--show-trace' to show detailed location information)
```
