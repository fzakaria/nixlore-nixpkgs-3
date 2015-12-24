From: "aboseley" <aboseley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: generic/setup.sh : host binaries in path cause problems
Date: Thu, 24 Dec 2015 06:34:54 +0000
Message-ID: <11901.c167054645@nixpkgs.nixlore.dev>
In-Reply-To: <11901@nixpkgs.nixlore.dev>
References: <11901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11901#issuecomment-167054645
X-GitHub-Login: aboseley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The use of this function, means that some of the crossDrv can run on the build machine

```
 forceNativeDrv = drv : if crossSystem == null then drv else                   
                            (drv // { crossDrv = drv.nativeDrv; });  
```

for example the gcc-cross-wrapper 

How do we identify the target architecture of a derivation, if not by crossDrv vs nativeDrv?
