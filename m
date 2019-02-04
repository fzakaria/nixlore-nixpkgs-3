From: "neirenoir" <neirenoir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Firejail drops OpenGL support
Date: Mon, 04 Feb 2019 16:12:13 +0000
Message-ID: <55191.c460307446@nixpkgs.nixlore.dev>
In-Reply-To: <55191@nixpkgs.nixlore.dev>
References: <55191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/55191#issuecomment-460307446
X-GitHub-Login: neirenoir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@matthewbauer I have checked from both the file browser and a terminal I used to join the Firefox jail, and it seems to be accessible from there. In fact, the whole /run/ directory seems fully accessible, with full execution privileges on the binaries.

Searching around, I found netblue30/firejail#1098, which I thought may be related to this, but then I found out NixOS already configures that option by default, so I am not sure what could be happening.

I have tried out to `firejail --noprofile glxgears`, and to my surprise, it doesn't work. It throws a `Error: couldn't get an RGB, Double-buffered visual` message before exiting. `firejail --noprofile glxinfo` shows a similar error: 
```
name of display: :0
Error: couldn't find RGB GLX visual or fbconfig
```

Weird thing is I can use Steam just fine. I guess it has to do with the weird chroot things it does.
