From: "RonnyPfannschmidt" <RonnyPfannschmidt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: selenium server cant start crome using its driver
Date: Sun, 29 Jan 2017 10:12:03 +0000
Message-ID: <15316.c275904746@nixpkgs.nixlore.dev>
In-Reply-To: <15316@nixpkgs.nixlore.dev>
References: <15316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15316#issuecomment-275904746
X-GitHub-Login: RonnyPfannschmidt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

retested on unstable

using
```
{pkgs ? import <nixpkgs> {}}:
with pkgs;

let
  env= buildEnv {
    name="env";
    paths= [
        google-chrome
        chromedriver
        selenium-server-standalone
        (python3.withPackages (ps: with ps; [ipython selenium]))
    ];
  };
in stdenv.mkDerivation {
    name="ee";
    buildInputs = [env];
}
```
chromedriver isnt working in any setup
