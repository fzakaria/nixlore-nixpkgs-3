From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: platformio package broken (on hardened NixOS)
Date: Wed, 06 May 2020 06:24:02 +0000
Message-ID: <86993.c624464260@nixpkgs.nixlore.dev>
In-Reply-To: <86993@nixpkgs.nixlore.dev>
References: <86993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/86993#issuecomment-624464260
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, it does work in that case. So this means I can't use platformio without compromising my security? I've tried with sudo, but if I try to setup a new project I'm not sure where it ends up. Of course, using sudo is not a preferable solution either.

```
$ sudo pio project init --board d1_mini

The current working directory / will be used for the project.

The next files/directories have been created in /
include - Put project header files here
lib - Put here project specific (private) libraries
src - Put project source files here
platformio.ini - Project Configuration File

Project has been successfully initialized! Useful commands:
`pio run` - process/build project from the current directory
`pio run --target upload` or `pio run -t upload` - upload firmware to a target
`pio run --target clean` - clean project (remove compiled files)
`pio run --help` - additional information
```

I guess I can temporarily enable the unprivileged userns clone when I want to use platformio, but it's a workaround at best.

The message comes from [here](https://github.com/NixOS/nixpkgs/blob/54eb2d10184124a8bd6cc01ff815c30aa8aebf35/pkgs/build-support/build-fhs-userenv/chrootenv/chrootenv.c#L111), indeed from the fhsenv.

I guess this isn't resolved then, but I'm also unsure if anything can be done about it or that I should just tread carefully whenever using any package that creates an fhsenv.
