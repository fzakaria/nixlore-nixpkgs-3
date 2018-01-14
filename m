From: "LisannaAtHome" <LisannaAtHome@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Add Intel Parallel Studio stdenv
Date: Sun, 14 Jan 2018 19:11:23 +0000
Message-ID: <32434.c357534123@nixpkgs.nixlore.dev>
In-Reply-To: <32434@nixpkgs.nixlore.dev>
References: <32434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32434#issuecomment-357534123
X-GitHub-Login: LisannaAtHome
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

buildFHSUserEnv doesn't appear to be the right tool for this job. I looked at it closer, and it appears to be geared towards wrapping a user-invoked program in a chroot, rather than setting up an FHS environment for a Nix build.

So, new plan is to steal all the logic from buildFHSUserEnv and shove it into runInLinuxVM to make a "runInFHSEnv", which I will use to run the installer.
