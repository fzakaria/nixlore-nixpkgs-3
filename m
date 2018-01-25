From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Error while building Sage
Date: Thu, 25 Jan 2018 12:28:32 +0000
Message-ID: <31714.c360452790@nixpkgs.nixlore.dev>
In-Reply-To: <31714@nixpkgs.nixlore.dev>
References: <31714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31714#issuecomment-360452790
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nevermind, I figured out how to reproduce the error myself (`--option` doesn't have any effect, I have to set `nix.useSandbox` gobally).

I've already fixed another issue (shebangs need to be patched immediately after extraction, not just after each package is built). I'll iterate until it works for me (and then hopefully for you, too).
