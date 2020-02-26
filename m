From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/version: obfuscate stateVersion to discourage modification
Date: Wed, 26 Feb 2020 16:34:50 +0000
Message-ID: <80907.c591520206@nixpkgs.nixlore.dev>
In-Reply-To: <80907@nixpkgs.nixlore.dev>
References: <80907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80907#issuecomment-591520206
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The problem with such a stateful `init-version` file with NixOS at least is that the build host isn't always the target host and evaluation could be delayed to deployment too. This means that in general there's no way to read the correct `init-version` for influencing evaluation.
