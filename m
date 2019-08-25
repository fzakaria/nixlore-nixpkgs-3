From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages: Switch to lib.makeScope for `overrideScope` support
Date: Sun, 25 Aug 2019 21:14:47 +0000
Message-ID: <67422.c524664209@nixpkgs.nixlore.dev>
In-Reply-To: <67422@nixpkgs.nixlore.dev>
References: <67422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67422#issuecomment-524664209
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jonringer Yeah I think that would create such a conflicting env because of how `buildInputs` treats python packages, but if you do this it should work:
```nix
{
  buildInputs = [
    jupyterlab_server
    (python3.withPackages (p: [ p.jsonschema ]))
  ];
}
```
