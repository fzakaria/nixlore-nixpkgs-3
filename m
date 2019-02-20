From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Python: package set updates before branch-off
Date: Wed, 20 Feb 2019 19:34:22 +0000
Message-ID: <55757.c465722734@nixpkgs.nixlore.dev>
In-Reply-To: <55757@nixpkgs.nixlore.dev>
References: <55757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55757#issuecomment-465722734
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Circular dependencies should be avoided so I suggest informing upstream. I however think they're aware of this. 

If I am correct, `pip` can handle this by first building the wheels, and then installing them in a single invocation. We can do that as well:
```nix
let
  jaraco_text_wheel = buildPythonPackage {
      name = "${pname}-${version}-wheel"
      ...
    installPhase = ''
      mkdir -p $out
      cp dist/* $out/
    '';
  };
  jaraco_collections_wheel = buildPythonPackage {
      name = "${pname}-${version}-wheel"
      ...
    installPhase = ''
      mkdir -p $out
      cp dist/* $out/
    '';
  };
  jaraco_collections_text = buildPythonPackage {
    unpackPhase = "true";
    buildPhase = ''
      mkdir -p dist
      cp ${jaraco_collections_wheel} dist/
      cp ${jaraco_text_wheel} dist/
    '';
  };
in {
  jaraco_text = jaraco_collections_text;
  jaraco_collections = jaraco_collections_text;
}
```
