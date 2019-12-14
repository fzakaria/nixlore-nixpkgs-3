From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] quartus: init at 19.1.0.670
Date: Sat, 14 Dec 2019 22:25:15 +0000
Message-ID: <75561.c565758484@nixpkgs.nixlore.dev>
In-Reply-To: <75561@nixpkgs.nixlore.dev>
References: <75561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75561#issuecomment-565758484
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Good question. I'm a fan myself of the command line tools that come with Quartus and I used them back when I was on Arch and I developed stuff for FPGA.

It's a good question to ask on the forum. The main issue is that there's the `runScript` argument which should be mandatory for this.

1 workaround I have in mind while thinking about it, is this:

Create a wrapper script that will replace the current `runScript`. Make this wrapper check it's `$0` and accordingly launch the right executable in the FHS env. Afterwards, create a wrapper _package_  that will create symlinks to that FHS' wrapper script and use different names in `$out/bin/`. This way, the symlinks will emulate a different `$0` and thus operate a different executables in the FHS environment.

I hope you can imagine what I'm describing. From AFAIK this is a common practice for example with rustup - there's only 1 executable and it checks it's `$0` in order to operate as `rustc` or `cargo` or whatever. The same is done also with bash and `sh` - if it's `$0` is `sh` it'll operate in a `sh` compatible mode.
