From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib: Make escapeShellArg more robust
Date: Tue, 21 Jun 2016 03:06:01 +0000
Message-ID: <16377.c227328735@nixpkgs.nixlore.dev>
In-Reply-To: <16377@nixpkgs.nixlore.dev>
References: <16377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16377#issuecomment-227328735
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@zimbatm: The dollar sign will allow for escape sequences, so for `escapeShellArg` this is usually not what we want, because we want to retain the original content for passing a Nix string (where we already have escapes as well) to the shell.
