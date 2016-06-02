From: "codyopel" <codyopel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ffmpeg has two different implementations
Date: Thu, 02 Jun 2016 16:38:21 +0000
Message-ID: <15930.c223348873@nixpkgs.nixlore.dev>
In-Reply-To: <15930@nixpkgs.nixlore.dev>
References: <15930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15930#issuecomment-223348873
X-GitHub-Login: codyopel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Profpatsch 
It was when I was trying to simplify what should be enabled by default (e.g. non-full only enables the bare minimum for applications building against ffmpeg), there is no reason to keep them separate anymore.

I rewrote the build in Triton recently, there are a few things that still need to be cleaned up, but it should give you an idea.  Keep in mind we have dropped `0.x` & `1.x` completely so if those versions are still maintained in nixpkgs you would need to add the necessary changes if you want to maintain a generic build.
https://github.com/triton/triton/blob/master/pkgs/all-pkgs/f/ffmpeg/

Feel free to remove me from maintainers when you update the build.
