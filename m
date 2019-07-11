From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/24] cling: init at 0.7.0
Date: Thu, 11 Jul 2019 23:31:29 +0000
Message-ID: <64319.c510690379@nixpkgs.nixlore.dev>
In-Reply-To: <64319@nixpkgs.nixlore.dev>
References: <64319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64319#issuecomment-510690379
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm able to reproduce the issue. Here is a complete log: https://gist.github.com/veprbl/b4bae4b25064edee9e1bda07697b9c79
I build with the expressions kindly provided by @thomasjm and add some extra environment to help with debugging:
```
VERBOSE = 1;
COLLECT_NO_DEMANGLE = 1;
enableParallelBuilding = false;
```
At first glance this appears to be an issue with static library linking order, but I'm not certain.
