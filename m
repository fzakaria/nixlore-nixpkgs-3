From: "mimame" <mimame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] texstudio: 2.11.0 -> 2.11.2
Date: Wed, 07 Dec 2016 12:01:11 +0000
Message-ID: <20026.c265430033@nixpkgs.nixlore.dev>
In-Reply-To: <20026@nixpkgs.nixlore.dev>
References: <20026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20026#issuecomment-265430033
X-GitHub-Login: mimame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @knedlsepp I think You need something like

`nix-shell -p texstudio 'texlive.combine { inherit (texlive) scheme-small pdftex ; }'`

Or in your configuration.nix
```
environment.systemPackages = with pkgs; [ 
  texstudio
  (texlive.combine {
    inherit (texlive) scheme-small pdftex;
  }) 
];
```

(off topic) Perhaps You prefer use latexmk -pdf instead of pdflatex directly

Best regards.
