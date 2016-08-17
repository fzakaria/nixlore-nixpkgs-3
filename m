From: "Zer0-" <Zer0-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python buildEnv does not work for python packages outside of nixpkgs
Date: Wed, 17 Aug 2016 08:42:00 +0000
Message-ID: <17785.c240350145@nixpkgs.nixlore.dev>
In-Reply-To: <17785@nixpkgs.nixlore.dev>
References: <17785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17785#issuecomment-240350145
X-GitHub-Login: Zer0-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You can pass a store path to at least build things. For example if I were to make a package that depends on trivial (needs trivial in its propagatedBuildInputs list) then I can pass the store path to trivial as an --arg to nix-build and it works. So I assumed this was a valid workflow.
