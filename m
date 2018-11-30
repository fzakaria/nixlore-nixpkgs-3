From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: macOS: ranlib timestamp resolution bugs break parallel builds?
Date: Fri, 30 Nov 2018 04:58:24 +0000
Message-ID: <51221.c443091628@nixpkgs.nixlore.dev>
In-Reply-To: <51221@nixpkgs.nixlore.dev>
References: <51221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/51221#issuecomment-443091628
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That might be a good reason to up the minimum version. Right now we set 10.11 as the minimum but I am planning to up it to 10.12 with #47678. Maybe bumping all the way to 10.13 wouldn't be that bad of an idea? 10.13 was released just a little over a year ago so it's somewhat of a quick turnaround for us. I would prefer to support up to 2 years back.

You can try it out by adding the symbol to this list:

https://github.com/NixOS/nixpkgs/blob/master/pkgs/os-specific/darwin/apple-source-releases/Libsystem/system_kernel_symbols

As an alternative, I'm thinking maybe we should just disable nanosecond precision in make? I think you can override it with ```make_cv_file_timestamp_hi_res=no```.
