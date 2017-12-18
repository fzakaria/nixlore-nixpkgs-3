From: "StillerHarpo" <StillerHarpo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: hdevtools can't find alex
Date: Mon, 18 Dec 2017 11:11:46 +0000
Message-ID: <32743.c352396619@nixpkgs.nixlore.dev>
In-Reply-To: <32743@nixpkgs.nixlore.dev>
References: <32743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32743#issuecomment-352396619
X-GitHub-Login: StillerHarpo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changing line 

    executableHaskellDepends = [ alex base hdevtools ];
to 
       
    executableHaskellDepends = [ base hdevtools alex];
    executableToolDepends = [ alex ];
in shell.nix fixed it

Edit: alex also has to be in executableHaskellDepends to use it
