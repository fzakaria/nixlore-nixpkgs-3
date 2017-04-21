From: "johnramsden" <johnramsden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] onboard: 1.4.1
Date: Fri, 21 Apr 2017 07:50:48 +0000
Message-ID: <24986.c296114062@nixpkgs.nixlore.dev>
In-Reply-To: <24986@nixpkgs.nixlore.dev>
References: <24986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24986#issuecomment-296114062
X-GitHub-Login: johnramsden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So, [I was told](https://answers.launchpad.net/onboard/+question/625302) the 'attic directory wasn't necesary anyway and removed it in the preBuild.

``` shell
    preBuild = ''
      rm -r Onboard/pypredict/attic
      sed -i 's:/bin/bash:${bash}/bin/bash:' ./setup.py
    '';
```
> [marmuta (marmuta)](https://launchpad.net/~marmuta) said 1 hour ago:	1
> This is probably DistUtilsExtra trying to make sense of the attic files and failing. I'm not sure what exactly happens, you would have to look at auto.py for that.
> However the easy fix is to simply delete the offending file(s). Nothing in the attic folder is even used. We should probably remove the whole folder, just to be safe.
> 
> [marmuta (marmuta)](https://launchpad.net/~marmuta) said 45 minutes ago:	2
> OK, Onboard/pypredict/attic is gone in trunk. The next release won't have it anymore.
> 

Now i'm getting:

```
running build_scripts
creating build/scripts-3.5
copying and adjusting onboard -> build/scripts-3.5
copying and adjusting onboard-settings -> build/scripts-3.5
changing mode of build/scripts-3.5/onboard from 644 to 755
changing mode of build/scripts-3.5/onboard-settings from 644 to 755
running build_i18n
intltool-update -p -g onboard
error: [Errno 2] No such file or directory: 'Onboard/pypredict/tools/model_info.py'
```
