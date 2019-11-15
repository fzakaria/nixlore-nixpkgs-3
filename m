From: "tekeri" <tekeri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add nginx perl modules
Date: Fri, 15 Nov 2019 12:00:31 +0000
Message-ID: <73198.c554333479@nixpkgs.nixlore.dev>
In-Reply-To: <73198@nixpkgs.nixlore.dev>
References: <73198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73198#issuecomment-554333479
X-GitHub-Login: tekeri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't have some perl module suitable for NixOS test since perl_module support is just needed for my private module (single file)...

FYI the following code can be used to run a perl module.
```
commonHttpConfig = ''
      ...
      perl_modules ${ nginx }/lib/perl5;
      perl_modules ${ makePerlPath [ HTTPDate ] };
      perl_modules ${ makePerlPath [ PHPSerialization ] };
      perl_modules ${ makePerlPath [ URI ] };
      perl_modules ${ ./perl_modules };
      perl_require my_private_module.pm;
      ...
'';
(...).locations."= /test".extraConfig = ''perl my_private_module::handler;'';
```
