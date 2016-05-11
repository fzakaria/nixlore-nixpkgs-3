From: "laMudri" <laMudri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_AgdaStdlib_=E2=80=93_permission_denied_in_build?=
Date: Wed, 11 May 2016 22:16:50 +0000
Message-ID: <15306.c218606968@nixpkgs.nixlore.dev>
In-Reply-To: <15306@nixpkgs.nixlore.dev>
References: <15306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15306#issuecomment-218606968
X-GitHub-Login: laMudri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`agdaPrelude` has the same issue, meaning that there has probably been some change in Agda. The problem seems to be that `agda` writes a `.agdai` file for each `.agda` file it checks, and some files it's checking are in the Nix store (specifically, in `/nix/store/...-Agda-2.5.1`). I think it's to do with [this](https://github.com/agda/agda/blob/master/CHANGELOG#L239). Maybe it would work if these were checked when building `Agda`.
