From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] [RFC] nixpkgs/tests: create nixos-independent PoC tests
Date: Mon, 16 Jul 2018 13:42:47 +0000
Message-ID: <36842.c405251502@nixpkgs.nixlore.dev>
In-Reply-To: <36842@nixpkgs.nixlore.dev>
References: <36842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36842#issuecomment-405251502
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On 18-07-16 06:27, Ryan Mulligan wrote:
> @timokau There is a pretty big difference between a procedure that provides advisory information about a build and one that stops a build from completing, so I'm not sure the nixpkgs-update binary checking will be that interesting for this.
> 
> nixpkgs-update tries to execute every file in the `bin` directory with a [bunch of different inputs](https://github.com/ryantm/nixpkgs-update/blob/5cf1bc67aa1165ab44df1091df84107688d4253e/src/Check.hs#L54), and it records how many files can get a non-zero exit code (with those inputs) and how many can output the new version string (with those inputs). I've learned I need to run the binaries with a [strict timeout](https://github.com/ryantm/nixpkgs-update/blob/5cf1bc67aa1165ab44df1091df84107688d4253e/src/Check.hs#L43), but still there are a few I've had to blacklist because they [get stuck during checking](https://github.com/ryantm/nixpkgs-update/blob/5cf1bc67aa1165ab44df1091df84107688d4253e/src/Blacklist.hs#L97).

Thanks for your input! I think the only difference is that currently the bot just runs all tests on all binaries. The checks talked about here would have to be a bit more selective.
