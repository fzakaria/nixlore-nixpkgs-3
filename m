From: "vaibhavsagar" <vaibhavsagar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ghcWithPackages wrapper does not work with ghc-8.10.1
Date: Fri, 27 Mar 2020 08:26:09 +0000
Message-ID: <79441.c604876773@nixpkgs.nixlore.dev>
In-Reply-To: <79441@nixpkgs.nixlore.dev>
References: <79441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/79441#issuecomment-604876773
X-GitHub-Login: vaibhavsagar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for looking into this! I tried the most obvious thing that came to mind and added `chmod +w $(readlink "${packageCfgDir}/package.cache.lock")` before the line that calls `ghc-pkg recache` but it didn't work because i can't change the permissions of files in the Nix store. Maybe there's another way to work around the read-only lock file?
