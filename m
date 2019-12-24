From: "pschuprikov" <pschuprikov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Building Firefox overlay fails on 18.09
Date: Tue, 24 Dec 2019 13:39:18 +0000
Message-ID: <54714.c568750346@nixpkgs.nixlore.dev>
In-Reply-To: <54714@nixpkgs.nixlore.dev>
References: <54714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/54714#issuecomment-568750346
X-GitHub-Login: pschuprikov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The problem is with `env-vars` being moved to the output of the `librefox` derivation, and later to `firefox`. If the issue is still relevant I could suggest replacing `setSourceRoot` with

```
preUnpack = ''
  mkdir src
  cd src
'';
sourceRoot = "."; 
```
