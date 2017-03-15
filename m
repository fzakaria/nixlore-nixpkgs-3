From: "sergei-mironov" <sergei-mironov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] trivial-builders.nix: add writeShellScriptBin builder
Date: Wed, 15 Mar 2017 17:14:59 +0000
Message-ID: <19050.c286813840@nixpkgs.nixlore.dev>
In-Reply-To: <19050@nixpkgs.nixlore.dev>
References: <19050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19050#issuecomment-286813840
X-GitHub-Login: sergei-mironov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@joachifm , I fixed the /bin/${name} location in the build expression.
Regarding the massive rebuild, unfortunately, yes, it will take place. Looks like we should make a choice: either add `checkPhase` to the `writeTextFile` or stick with the 2-staged expression I posted originally:
```
  # Create a Shell script, check its syntax
  writeShellScriptBin = name : text :
    let
      s = writeScriptBin name ''
        #!${stdenv.shell}
        ${text}
      '';
    in
      runCommand name {} ''
        ${stdenv.shell} -n ${s}/bin/${name}
        cp -v -r ${s} $out
      '';
```

I there is a compromise, please let me know.
