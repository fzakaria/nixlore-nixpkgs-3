From: "svanderburg" <svanderburg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] Mobile updates
Date: Wed, 28 Nov 2018 19:50:07 +0000
Message-ID: <50596.c442581216@nixpkgs.nixlore.dev>
In-Reply-To: <50596@nixpkgs.nixlore.dev>
References: <50596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50596#issuecomment-442581216
X-GitHub-Login: svanderburg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Ericson2314 I now started investigating whether I can separate the androidndkPackages from androidenv (on the upstream master branch).

The idea is that I first try to separate it and check whether the functionality still works (e.g. whether there are no regressions). If this succeeds, then I apply the patches that provide my new SDK implementation. Finally, I will fix the androidndk packages to work with the NDK bundled with the new SDK implementation (version 18b).

Is there simple way to test how this cross compiling stuff works? I noticed that there is `bionic` in `all-packages.nix`, but I can't seem to build it by running:

```bash
$ nix-build -A bionic
```
The above command throws an assertion error.

I probably need to supply a bunch of cross compiling parameters, but from the documentation it is not clear to me how I can, for example, build on my `x86_64-linux` system a `bionic` implementation for ARM or x86_64 (or whatever targets are supported).

Is there simple testcase that I can run to make `bionic` build properly?
