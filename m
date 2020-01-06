From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cadence doesn't see jack
Date: Mon, 06 Jan 2020 01:13:26 +0000
Message-ID: <55574.c570969534@nixpkgs.nixlore.dev>
In-Reply-To: <55574@nixpkgs.nixlore.dev>
References: <55574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/55574#issuecomment-570969534
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Libraries are generally patched like this:

https://github.com/NixOS/nixpkgs/blob/e1ce60ae7ae5cc7626541012f0380e338cdb99ab/pkgs/development/python-modules/python-vlc/default.nix#L22-L27

The place to patch:

https://github.com/falkTX/Cadence/blob/9324d24e065f23de4fd1036f1c760e8f1ed3d218/src/jacklib.py#L34
