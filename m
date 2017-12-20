From: "markus1189" <markus1189@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Haskell: Different versions of text from transitive package from Turtle vs direct use
Date: Wed, 20 Dec 2017 06:39:13 +0000
Message-ID: <32837.c352978446@nixpkgs.nixlore.dev>
In-Reply-To: <32837@nixpkgs.nixlore.dev>
References: <32837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32837#issuecomment-352978446
X-GitHub-Login: markus1189
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I removed the `.cabal` directory (totally guilty of using that recently)

But now I get:
```
echo ":m +Data.Text" | nix-shell -I nixpkgs=https://github.com/NixOS/nixpkgs/archive/master.tar.gz -p 'ghc.withPackages (p: with p; [ text turtle ])' --command "ghci -XOverloadedStrings"        
GHCi, version 8.0.2: http://www.haskell.org/ghc/  :? for help                                                                                                                                                      
Prelude>                                                                                                                                                                                                           
<no location info>: error:                                                                                                                                                                                         
    Could not find module ‘Data.Text’                                                                                                                                                                              
    Perhaps you haven't installed the "dyn" libraries for package ‘text-1.2.2.2@text-1.2.2.2-KC7dWoG09dA1F6jKj5GSqh’?                                                                                              
    Use -v to see a list of the files searched for.                                                                                                                                                                
Prelude> Leaving GHCi.
```
Why does it no longer find `text`?
