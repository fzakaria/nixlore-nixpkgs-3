From: "pca006132" <pca006132@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: octave cannot read image (imread)
Date: Sat, 12 Sep 2020 08:52:51 +0000
Message-ID: <54929.c691448670@nixpkgs.nixlore.dev>
In-Reply-To: <54929@nixpkgs.nixlore.dev>
References: <54929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/54929#issuecomment-691448670
X-GitHub-Login: pca006132
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> 
> 
> Octave has been through some changes since the issue was created and graphicsmagick is in the `buildInputs` of the default build. So this works for me now:
> 
> ```
> octave --eval 'imread("me.jpg");'
> ```
> 
> I do get a warning though:
> 
> ```
> warning: your version of GraphicsMagick limits images to 8 bits per pixel
> ```
> 
> I'm not sure why is that, as we are using the latest GraphicsMagick but anyway that's a topic for a different issue which I hope to remember to test on the next update. I'm closing, reopen if you my observation is incorrect.

This is due to the default `quantumdepth` being set to 8 in the graphics magick, modifying that could solve the issue. I just got this issue today when I was doing my computer vision homework for a course and spent 1 hour recompiling octave from source. I wonder if this is a common issue for others, and should I post a PR to set the `quantumdepth` to 16/32, but idk what is the commonly used number in other distributions. 

https://github.com/NixOS/nixpkgs/blob/04cea8b44a65a9cbb515b5d1996ccbe80088a84a/pkgs/applications/graphics/graphicsmagick/default.nix#L3
