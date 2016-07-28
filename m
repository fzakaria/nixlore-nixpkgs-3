From: "spinus" <spinus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Naming of packages
Date: Thu, 28 Jul 2016 18:15:08 +0000
Message-ID: <11052.c235979358@nixpkgs.nixlore.dev>
In-Reply-To: <11052@nixpkgs.nixlore.dev>
References: <11052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11052#issuecomment-235979358
X-GitHub-Login: spinus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Rok, +1

2016-07-28 18:21 GMT+01:00 Rok Garbas notifications@github.com:

> @FRidh https://github.com/FRidh topic smells a bit like bikeshading.
> but i'll try to write some reasoning :)
> 
> i don't see any reason why we shouldn't use upstream names.
> - it would be easier to use tools like vulnix to see what is being
> - it does not make any difference to have it either way for tools that
>   generate nix expressions
> - (reply to @peti https://github.com/peti's consern) with pypi2nix i
>   generated a python environment which is what you would pass into a
>   function, eg.
> 
> { pythonPackages }:...
>    buildInputs = [ pythonPackages."foo" ... ];
>    propagatedInputs = [ pythonPackages."bar" ... ];...
> 
> but maybe this is because in python you can only use one version of
> package in your python environment. i think this is the same in haskell,
> but i'm not an expert.
> - there is also an alternative syntax you can use
> 
> { something, ... } @ args...   buildInputs = [ someting args."3d-graphics" ... ];...
> 
> this is my 2 cents, fire away :)
> 
> —
> You are receiving this because you commented.
> Reply to this email directly, view it on GitHub
> https://github.com/NixOS/nixpkgs/issues/11052#issuecomment-235963652,
> or mute the thread
> https://github.com/notifications/unsubscribe-auth/AA6CD-ky7X-rD2VWaV5kEwHTd2S2udPbks5qaOT8gaJpZM4Gi9jT
> .

## 

Tomasz Czyż
