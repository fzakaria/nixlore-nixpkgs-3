From: "deliciouslytyped" <deliciouslytyped@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Wikidpad package (WIP)
Date: Fri, 02 Aug 2019 02:30:54 +0000
Message-ID: <55681.c517524073@nixpkgs.nixlore.dev>
In-Reply-To: <55681@nixpkgs.nixlore.dev>
References: <55681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/55681#issuecomment-517524073
X-GitHub-Login: deliciouslytyped
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Snippet in the interim
```nix
{lib, writeShellScript, fetchFromGitHub, stdenv, python37, callPackage}:                                                                                                                                                                                                      
let
  wx = (callPackage ./path/to/wxpython/default.nix {}).overridePythonAttrs (old: { doCheck = false; });                                                                                                                                                                                
  python = python37.withPackages (p: [ wx p.six ]);
  exe = src: python: writeShellScript "wikidpad" ''                                                                                                                                                                                                                           
    cd ${src}
    ${python}/bin/python ${src}/WikidPad.py
    '';
  src = fetchFromGitHub {inherit (lib.importJSON ./WikidPad.json) owner repo rev sha256;};
in
  exe src python
```
Latest WikidPad master:
```json
{
    "owner": "WikidPad",
    "repo": "WikidPad",
    "rev": "558109638807bc76b4672922686e416ab2d5f79c",
    "sha256": "0hrpzv4hhqi859af0zkik9rhwshk18wphvr6vwrs924h0dm3g3qa"
}
```
