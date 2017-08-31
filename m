From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] stdenv-setup: fix substituteAll with set -eu
Date: Thu, 31 Aug 2017 19:57:01 +0000
Message-ID: <28799.c326403942@nixpkgs.nixlore.dev>
In-Reply-To: <28799@nixpkgs.nixlore.dev>
References: <28799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28799#issuecomment-326403942
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dezgeg
> overriding a builtin feels dirty

Actually, overriding builtins with functions is well defined:

     2. If the name does not match a function, the shell searches for it in the list of shell builtins.

https://www.gnu.org/software/bash/manual/html_node/Command-Search-and-Execution.html

Nevertheless, I'm going to continue with `awk` for now.

Could someone test this on hydra? I have successfully built some packages on Linux and Darwin with this pull request, but I don't know how to test properly without hydra.
