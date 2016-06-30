From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fish: NixOS module is broken because of /share/fish/vendor_completions.d
Date: Thu, 30 Jun 2016 09:09:59 +0000
Message-ID: <16614.c229604866@nixpkgs.nixlore.dev>
In-Reply-To: <16614@nixpkgs.nixlore.dev>
References: <16614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16614#issuecomment-229604866
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That doesn’t seem to be the fault of the fish module, as this minimal system shows, which builds just fine:
```
nix-build -E '(import <nixpkgs/nixos> { configuration = { programs.fish.enable = true; }; }).vm'
```
What is the last commit where it still works? Has it worked at all in the past?
