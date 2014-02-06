From: "jagajaga" <jagajaga@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ghc-pkg: add user libs
Date: Thu, 06 Feb 2014 17:50:43 +0000
Message-ID: <1690.c34350221@nixpkgs.nixlore.dev>
In-Reply-To: <1690@nixpkgs.nixlore.dev>
References: <1690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1690#issuecomment-34350221
X-GitHub-Login: jagajaga
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Am I right that this will work right only if I've installed ghc in user env?
But in this case I get an error like 
`ghc/x86_64-linux-7.6.3/package.conf.d/package.cache 
 openBinaryFile: does not exist (No such file or directory)`
And can't compile anything with ghc.
The solution is to link `~/.nix-profile/lib/ghc-7.6.3/package.conf.d/package.cache` to `~/.ghc/x86_64-linux-7.6.3/package.conf.d/package.cache` but I think it's not good way.
