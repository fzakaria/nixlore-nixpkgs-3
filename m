From: "wizzup" <wizzup@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: How to use nodePackages jsonlint in nix-shell?
Date: Mon, 07 Aug 2017 09:05:13 +0000
Message-ID: <27952.c320610544@nixpkgs.nixlore.dev>
In-Reply-To: <27952@nixpkgs.nixlore.dev>
References: <27952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27952#issuecomment-320610544
X-GitHub-Login: wizzup
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Solved** by following instruction in `pkgs/development/node-packages/README.md` 
* add `jsonlint` to `node-packages-v6.json` 


      $ git diff upstream/master pkgs/development/node-packages/node-packages-v6.json 
      diff --git a/pkgs/development/node-packages/node-packages-v6.json b/pkgs/development/node-packages/node-packages-v6.json
      index b50b47ac0a..66710036d0 100644
      --- a/pkgs/development/node-packages/node-packages-v6.json
      +++ b/pkgs/development/node-packages/node-packages-v6.json
      @@ -33,6 +33,7 @@
      , "jshint"
      , "json"
      , "js-beautify"
      +, "jsonlint"
      , "jsontool"
      , "json-server"
      , "js-yaml"

* run `generate.sh` to re-generate `node-packages-v6.nix` that have `jsonlint = nodeEnv.buildNodePackage ... `
