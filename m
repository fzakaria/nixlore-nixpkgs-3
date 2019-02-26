From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixops: make overrides build instead of failing with 'nixops-_version_-py2-none-any.whl is not a valid wheel filename'
Date: Tue, 26 Feb 2019 04:45:20 +0000
Message-ID: <41472.c467293457@nixpkgs.nixlore.dev>
In-Reply-To: <41472@nixpkgs.nixlore.dev>
References: <41472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41472#issuecomment-467293457
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Something we're using:

```
        nixops = (import (fetchFromGitHub {
          owner = "hercules-ci";
          repo = "nixops";
          rev = "b3cac58dc22cea42c1c47b4c1f13d23cbe377e1d";
          sha256 = "0lgaiczp02p3mbqbd9wc4sxrcwaym3sbkixb85n1id5j6rpwxs4h";
          } + "/release.nix") { nixpkgs = pkgs.path; }).build.x86_64-linux;
```
