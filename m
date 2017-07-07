From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] only add existing directories to PATH
Date: Fri, 07 Jul 2017 15:56:48 +0000
Message-ID: <27216.c313721770@nixpkgs.nixlore.dev>
In-Reply-To: <27216@nixpkgs.nixlore.dev>
References: <27216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27216#issuecomment-313721770
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We don't check for existence on purpose so that you don't need to log out when a path element is first created. For example, if `~/.nix-profile/bin` doesn't exist, it should still be added to `$PATH` so that you don't need to log in again after running `nix-env -i` for the first time.
