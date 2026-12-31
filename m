From: "liamwb" <liamwb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: zotero. Flaky build inputs due to hammering archive.org
Date: Thu, 31 Dec 2026 01:32:42 +0000
Message-ID: <609634.c8240692666@nixpkgs.nixlore.dev>
In-Reply-To: <609634@nixpkgs.nixlore.dev>
References: <609634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/609634#issuecomment-8240692666
X-GitHub-Login: liamwb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have also been having this issue. Another work-around is to manually download the file and then make an overlay, something like (llm-generated)
```# temp fix for zotero's jank
# see https://github.com/NixOS/nixpkgs/issues/609634
{ lib, ... }:
let
  fixPostPatch =
    pp:
    let
      oldCrl = "/nix/store/g2snc8hqrvqxx8bqpa5a0m1snp5l4lv9-firefox-onecrl";
      plain = builtins.unsafeDiscardStringContext pp;
      ctx = builtins.getContext pp;
      keep = removeAttrs ctx (lib.filter (lib.hasSuffix "-firefox-onecrl.drv") (lib.attrNames ctx));
    in
    assert lib.assertMsg (lib.hasInfix oldCrl plain)
      "zotero onecrl overlay is stale: nixpkgs changed the file; update or remove it";
    builtins.appendContext (builtins.replaceStrings [ oldCrl ] [ "${./firefox-onecrl}" ] plain) keep;
in
{
  nixpkgs.overlays = [
    (final: prev: {
      zotero = prev.zotero.overrideAttrs (old: {
        postPatch = fixPostPatch old.postPatch;
        npmDeps = old.npmDeps.overrideAttrs (o: {
          postPatch = fixPostPatch o.postPatch;
        });
      });
    })
  ];
}
```
where ./firefox-onecrl is the manually downloaded file. Might be helpful for people with multiple machines using the same config?
