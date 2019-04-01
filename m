From: "costrouc" <costrouc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: New package: nltk data?
Date: Mon, 01 Apr 2019 10:27:46 +0000
Message-ID: <56094.c478524646@nixpkgs.nixlore.dev>
In-Reply-To: <56094@nixpkgs.nixlore.dev>
References: <56094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/56094#issuecomment-478524646
X-GitHub-Login: costrouc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here is an example to get you started. Happy to help you along the way if you would like to create a PR.
```nix
{ pkgs ? import <nixpkgs> { } }:

let packages = {
      perluniprops = pkgs.fetchzip {
        url = https://raw.githubusercontent.com/nltk/nltk_data/gh-pages/packages/misc/perluniprops.zip;
        sha256 = "00dblv8whpkdrfar5fngs4i7p48yl4k3wn3dndy2djyb1gbw1qd0";
      };
      bllip = pkgs.fetchzip {
        url = https://raw.githubusercontent.com/nltk/nltk_data/gh-pages/packages/models/bllip_wsj_no_aux.zip;
        sha256 = "00h91fwlhb9dghia0wg1m39laci75rgw4w3yhl0i9gv5bw4hgnnx";
      };
  };
in
pkgs.runCommand "nltk-download" {} ''
    mkdir -p $out
    ln -sf ${packages.perluniprops}/ $out/perluniprops
    ln -sf ${packages.bllip}/ $out/bllip
  ''
```
