From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: haskellPackages.stack seems to have incorrect runtime dependencies
Date: Wed, 04 May 2016 15:07:26 +0000
Message-ID: <15216.c216894970@nixpkgs.nixlore.dev>
In-Reply-To: <15216@nixpkgs.nixlore.dev>
References: <15216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15216#issuecomment-216894970
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@rrnewton the usual approach I use is to patch the source to point at the full store path of the tools in question. Something like

``` nix
{
  patchPhase = ''
     substituteInPlace path/to/relevant/source.hs \
       --replace 'findInSearchPath "git"' '"${pkgs.git}/bin/git"'
  '';
}
```
