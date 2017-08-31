From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] stdenv-setup: fix substituteAll with set -eu
Date: Thu, 31 Aug 2017 22:02:11 +0000
Message-ID: <28799.c326432450@nixpkgs.nixlore.dev>
In-Reply-To: <28799@nixpkgs.nixlore.dev>
References: <28799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28799#issuecomment-326432450
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@copumpkin You are right, since 2bc7b4e134079cf72307538e57b8968cfb27d70c Darwin always uses Bash from nixpkgs for `setup.sh`. However, over programs from bootstrap-tools (including `env` and `awk`) are not in `PATH` during early stages (when the shell is `${bootstrapTools}/bin/bash`), e.g. `env` or `awk 'BEGIN {}'` at the beginning of `setup.sh` will cause failure, so it is not quite safe to use them at the moment… Currently bootstrap succeeds because early stages do not call `substituteAll`
