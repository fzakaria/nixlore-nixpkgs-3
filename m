From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xquartz: fix build
Date: Sat, 12 May 2018 23:14:49 +0000
Message-ID: <40407.c388589734@nixpkgs.nixlore.dev>
In-Reply-To: <40407@nixpkgs.nixlore.dev>
References: <40407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40407#issuecomment-388589734
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So, it looks like it has to do with the ```s/mesa_noglu/libGLU/``` change. I misread the original as ```mesa_glu``` and ```libGLU = libGLDarwinOr mesa_glu```. I believe to work correctly you would have to do something like this as an arg:

```
mesa_noglu = (if stdenv.isDarwin then libGLDarwin else mesa_noglu);
```

BTW I find the ```libGLDarwinOr``` incredibly confusing to work with. I don't have any time right now but if anyone can, a commit replacing all ```libGLDarwinOr``` with ```if stdenv.isDarwin then libGLDarwin else alternative``` would make things much more verbose. Not sure which style is preferred but using the if statement each time is clearer to me.

@vcunat Are you able to take care of this? I am not on a Linux system right now so can't debug but the above change should work. I will be available tomorrow (UTC-5) though if no one has gotten to it yet.
