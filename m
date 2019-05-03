From: "typedfern" <typedfern@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Gimp plugin "resynthesizer2" is not actually installed
Date: Fri, 03 May 2019 23:03:00 +0000
Message-ID: <60834.c489265807@nixpkgs.nixlore.dev>
In-Reply-To: <60834@nixpkgs.nixlore.dev>
References: <60834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/60834#issuecomment-489265807
X-GitHub-Login: typedfern
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> You need to make the plugins available to GIMP, not install it locally. The following should work:
> 
> ```nix
> (gimp-with-plugins.override { plugins = [ gimpPlugins.resynthesizer2 ]; })
> ```

Just tried it (on a nix shell) - but same result; the resulting installation of gimp-with-plugins links to a resynthesizer2 package that lacks the native executables, only has the python scripts (which don't work without the executables)
