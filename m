From: "tmplt" <tmplt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: geant4 derivations cannot be built in a sandbox
Date: Tue, 08 May 2018 02:24:48 +0000
Message-ID: <39766.c387264387@nixpkgs.nixlore.dev>
In-Reply-To: <39766@nixpkgs.nixlore.dev>
References: <39766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39766#issuecomment-387264387
X-GitHub-Login: tmplt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I figure something like
```nix
let
  concat = { left, right }: left + right;
in
  lib.mapAttrs concat { first = { left = "foo"; right = "bar"; }; }
```
should work, but this isn't the case at all. Am I using the wrong map function?
