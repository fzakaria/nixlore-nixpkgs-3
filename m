From: "afrepues" <afrepues@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] WIP: gmime3: init at 3.0.1
Date: Thu, 31 Aug 2017 20:09:50 +0000
Message-ID: <28796.c326407054@nixpkgs.nixlore.dev>
In-Reply-To: <28796@nixpkgs.nixlore.dev>
References: <28796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28796#issuecomment-326407054
X-GitHub-Login: afrepues
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am trying to build one with:
```nix
nix-shell -E 'with import <nixpkgs> { }; runCommand "dummy" { buildInputs = [ (notmuch.override { gmime = gmime3 ; }) ]; }' -I "nixpkgs=$PWD"
```
but keep getting the error

> error: expression does not evaluate to a derivation (or a set or list of those)

So I added to `pkgs/top-level/all-packages.nix`:
```nix
  notmuchGMime3 = callPackage ../applications/networking/mailreaders/notmuch {  gmime = gmime3; };
```
And then ran `nix-shell -A notmuchGMime3 -I "nixpkgs=$PWD"` and it can't find GMime 3.

I just so happens that it needs GLib anyways, and if I add it to the build inputs there GMime 3 does get detected, but I suspect that packages that don't depend directly on GLib will need `propagatedNativeBuildInputs` or similar.
