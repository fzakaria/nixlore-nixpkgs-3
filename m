From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: locatingRules for DocBook on emacs
Date: Sun, 08 Sep 2019 21:22:13 +0000
Message-ID: <68236.c529242917@nixpkgs.nixlore.dev>
In-Reply-To: <68236@nixpkgs.nixlore.dev>
References: <68236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/68236#issuecomment-529242917
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I verified that the following works.
```nix
let
 pkgs = import <nixpkgs> {};
 inherit (pkgs) emacsPackages docbook5 writeText;

 schemas = writeText "schemas.xml" ''
   <locatingRules xmlns="http://thaiopensource.com/ns/locating-rules/1.0">
     <namespace ns="http://docbook.org/ns/docbook" uri="${docbook5}/share/xml/docbook-5.0/rng/docbookxi.rnc"/>
   </locatingRules>
 '';

in emacsPackages.emacsWithPackages (epkgs: [
 (emacsPackages.trivialBuild {
   pname = "nix-docbook-mode";
   version = "1970-01-01";
   src = writeText "default.el" ''
     (eval-after-load 'rng-loc
       '(add-to-list 'rng-schema-locating-files "${schemas}"))
     (global-set-key (kbd "<C-return>") 'nxml-complete)
   '';
 })
])
```
