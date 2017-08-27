From: "joepie91" <joepie91@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Auto-upgrade fails when using fetchTarball with a .tar.gz
Date: Sun, 27 Aug 2017 08:02:36 +0000
Message-ID: <28527.c325183436@nixpkgs.nixlore.dev>
In-Reply-To: <28527@nixpkgs.nixlore.dev>
References: <28527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/28527#issuecomment-325183436
X-GitHub-Login: joepie91
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, that's not really a generalizable solution though - if I use something new, this will break again, and it wouldn't be obvious unless I diligently checked my `nixos-upgrade` unit logs.

It'd probably be more practical to have something as a default that just uses the current system environment, since that way it'd match the command-line behaviour and therefore provide the least astonishment.
