From: "nbp" <nbp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: A mechanism to make configuration assertions about NixOS configurations
Date: Fri, 08 Jan 2016 19:44:20 +0000
Message-ID: <11911.c170104285@nixpkgs.nixlore.dev>
In-Reply-To: <11911@nixpkgs.nixlore.dev>
References: <11911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11911#issuecomment-170104285
X-GitHub-Login: nbp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

1. You can make an attribute set which contains random things, including a library of functions that you want to make available to other modules.  Or, you can use `_modules.args` to extend the list of arguments the same way.
2. Do not use `mkForce` on `assertions`, this will just get rid of all other modules assertions.  And no such thing should be used.  So, if you want to make a patch to prevent uses of `mkOverride` on `assertions` I would be fine with it.
