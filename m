From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pmount isn't installed with suid root
Date: Thu, 03 Aug 2017 10:58:27 +0000
Message-ID: <19617.c319937318@nixpkgs.nixlore.dev>
In-Reply-To: <19617@nixpkgs.nixlore.dev>
References: <19617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19617#issuecomment-319937318
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

setuidPrograms has been replaced with security.wrappers:

```
 security.wrappers = {
   pmount.source = "${pkgs.pmount}/bin/pmount"; 
   pumount.source = "${pkgs.pmount}/bin/pumount";
 };
```
https://nixos.org/nixos/options.html#security.wrappers
```
