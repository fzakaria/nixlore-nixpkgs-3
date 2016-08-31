From: "layus" <layus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Python: split buildPythonPackage into two functions
Date: Wed, 31 Aug 2016 09:48:18 +0000
Message-ID: <18143.c243714536@nixpkgs.nixlore.dev>
In-Reply-To: <18143@nixpkgs.nixlore.dev>
References: <18143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18143#issuecomment-243714536
X-GitHub-Login: layus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, python.mkDerivation looks good at first, but if people do like below, then the ambiguity persists :-).

```
{ ... }:
with stdenv;
with python;

...

mkDerivation { 
    ...
}
```
