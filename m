From: "nbp" <nbp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Handle "eager NixOS options" differently
Date: Wed, 22 Mar 2017 21:57:04 +0000
Message-ID: <24167.c288552570@nixpkgs.nixlore.dev>
In-Reply-To: <24167@nixpkgs.nixlore.dev>
References: <24167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24167#issuecomment-288552570
X-GitHub-Login: nbp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think the terms "eager" and "prioritize" are the right one.  There is no option hierarchy in NixOS apart from the dependencies between definitions.

What you want to say, if I understand correctly, is that the configuration used to build the result should be the one described instead of the one which is currently running.

This is in some sort similar to `nixos-rebuild` fetching the latest `nix` version before evaluating again the configuration.
