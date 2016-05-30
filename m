From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixpkgs is increasing with each Haskell LTS release for 400+ Kb
Date: Mon, 30 May 2016 15:07:21 +0000
Message-ID: <14897.c222511289@nixpkgs.nixlore.dev>
In-Reply-To: <14897@nixpkgs.nixlore.dev>
References: <14897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14897#issuecomment-222511289
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think we need `fetchTarball` here. It doesn't seem terrible for a particular nixpkgs version to be tied to a particular `haskellPackages` version, so updating the ref and sha256 every so often (with e.g., `import (fetchFromGitHub { owner = "peti"; repo = "haskellPackages"; ... })`) doesn't seem too bad.

Ideally, I'd like there to be a hard rule that `fetchTarball` appear nowhere in nixpkgs.
