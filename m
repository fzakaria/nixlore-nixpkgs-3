From: "typetetris" <typetetris@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `fetchFromGitLab` uses an URL endpoint, which is broken at the moment for gitlab.com
Date: Fri, 20 Apr 2018 08:04:40 +0000
Message-ID: <39200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39200
X-GitHub-Login: typetetris
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
`fetchFromGitLab` uses

url = "https://gitlab.com/${owner}/${repo}/repository/archive.tar.gz?ref=${rev}";

which always downloads tip of default branch at the moment. According to
gitlab.com documentation `sha` should be used as url parameter instead
of `ref` but that doesn't work either.

### Steps to reproduce

`wget https://gitlab.com/procps-ng/procps/repository/archive.tar.gz?ref=v3.3.13`
and look at the NEWS file in the archive, it mentions v3.3.14.

Change one digit in the hash for procps-ng in nixpkgs, to make nix-build redownload
the source and watch the hash change completely.

## Technical details

It is not really i nixpkgs issue, but we need to work around here. The URL
`url = "https://gitlab.com/${owner}/${repo}/-/archive/${rev}/${repo}-${rev}.tar.gz"`
works correctly, but isn't documented. I will make a pr to use that url instead.

https://gitlab.com/gitlab-org/gitlab-ce/issues/38830#note_68374704

suggests it will become the official url for fetching archives from gitlab.com.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/39200
