From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: A possible solution for screen tearing on nVidia
Date: Thu, 15 Feb 2018 16:29:56 +0000
Message-ID: <34977.c365982323@nixpkgs.nixlore.dev>
In-Reply-To: <34977@nixpkgs.nixlore.dev>
References: <34977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34977#issuecomment-365982323
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can confirm that the video shows tearing but after adding 
```
services.xserver.screenSection = ''
    Option "metamodes" "nvidia-auto-select +0+0 { ForceCompositionPipeline = On }"
  '';
``` 

things are much better.

This is with KDE.
