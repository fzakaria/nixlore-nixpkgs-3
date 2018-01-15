From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Set man page path correctly
Date: Mon, 15 Jan 2018 03:05:11 +0000
Message-ID: <23601.c357571906@nixpkgs.nixlore.dev>
In-Reply-To: <23601@nixpkgs.nixlore.dev>
References: <23601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23601#issuecomment-357571906
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The solution is to build a derivation that wraps e.g. man and sets the env var accordingly, similar as what is done with aspell.

Do you think we should also remove MANPATH from NixOS profile? Right now I think MANPATH is set somewhere in NixOS which is probably why more people aren't complaining about man not working. It would be nice to handle this entirely within nixpkgs so both NixOS and non-NixOS can benefit equally. There might be a technical reason why it's not possible though.
