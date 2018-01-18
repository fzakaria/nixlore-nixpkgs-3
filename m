From: "sifmelcara" <sifmelcara@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rstudio: 1.1.383 -> 1.1.414
Date: Thu, 18 Jan 2018 07:19:08 +0000
Message-ID: <33901.c358559348@nixpkgs.nixlore.dev>
In-Reply-To: <33901@nixpkgs.nixlore.dev>
References: <33901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33901#issuecomment-358559348
X-GitHub-Login: sifmelcara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm... It even failed to show the gui on current master.
```
This application failed to start because it could not find or load the Qt platform plugin "xcb"
in "".

Reinstalling the application may fix this problem.
Aborted
```
After bisecting, I found it was broken by #33297 being merged into master.
Maybe this issue is also related to #33702 ?

@joncfoo Although I'm not a expert about R and rstudio, I think you may got that `0.8.5` version because you have installed rsconnect in your home directory? (`~/R` maybe?)
When I tried your command, rstudio simply tells me that rsconnect is not installed.
Also it seems there is no need to manually fetch packages when compiling rstudio anymore.. because upstream have decided to not to install those packages when installing rstudio ( https://github.com/rstudio/rstudio/commit/3198140bd693725551fd9992cc44a2bf89c6cc51#diff-a5cf8527025032071e38a684d4b25d01 )
