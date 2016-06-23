From: "luispedro" <luispedro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: neovim fails to enable syntax highlighting as non-root user
Date: Thu, 23 Jun 2016 22:26:55 +0000
Message-ID: <15805.c228204529@nixpkgs.nixlore.dev>
In-Reply-To: <15805@nixpkgs.nixlore.dev>
References: <15805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15805#issuecomment-228204529
X-GitHub-Login: luispedro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I see the same thing on nixos. The culprit seems to be a very long `XDG_DATA_DIRS` environmental variable.

If `XDG_DATA_DIRS` is longer than 2955 characters on my system, I get the error above. Otherwise, I get syntax highlighting.
