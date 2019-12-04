From: "jollheef" <jollheef@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gitea startup is broken
Date: Wed, 04 Dec 2019 18:49:07 +0000
Message-ID: <74849.c561786105@nixpkgs.nixlore.dev>
In-Reply-To: <74849@nixpkgs.nixlore.dev>
References: <74849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/74849#issuecomment-561786105
X-GitHub-Login: jollheef
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Pretty strange. It works for me ([complete configuration](https://code.dumpstack.io/infra/code.dumpstack.io/src/branch/master/configuration.nix)).

You can try to disable it at all (`lib.mkForce "";`) and if it'll still not work then just change in the same way all other parameters to default values that were introduced in d0261f6036751a5daecc903569875c9c7a9eb259.

p.s. probably there's must be something like a mkForceRemove, but I haven't found anything in manual.
