From: "pbogdan" <pbogdan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Linking errors on `staging-next`, missing flags
Date: Sat, 05 Jan 2019 07:38:47 +0000
Message-ID: <53001.c451635292@nixpkgs.nixlore.dev>
In-Reply-To: <53001@nixpkgs.nixlore.dev>
References: <53001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/53001#issuecomment-451635292
X-GitHub-Login: pbogdan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've been collecting some fixes on https://github.com/NixOS/nixpkgs/compare/staging-next...pbogdan:dt-needed (mostly just adding LDFLAGS as needed, mixed with some patches). As far as differences between Nix(OS) and other distros so far I've seen examples of:

* other distros already patching the issue
* differences in flags propagated from within transitive dependencies via pkg-config
* differences in behaviour of the build system
* differences in configure flags skipping build of some parts of the code

though I haven't inspected each and every failing package beyond adding needed flags (or adding patches where I did).
