From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: numpy with openblas doesn't seem to actually use openblas
Date: Thu, 16 Apr 2015 23:22:47 +0000
Message-ID: <6772.c93861153@nixpkgs.nixlore.dev>
In-Reply-To: <6772@nixpkgs.nixlore.dev>
References: <6772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6772#issuecomment-93861153
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@teh Please post the output of `cat /proc/cpuinfo` and specify if you have set `config.openblas.preferLocalBuild` and `config.openblas.target`. Note that OpenBLAS does not support generic (non-CPU-specific) builds, so on x86_64 you are getting an Opteron-optimized build unless you override these options. It looks like that's not compatible with your current CPU. Note that this is why I opposed replacing ATLAS with OpenBLAS in the first place--ATLAS supports generic builds!
