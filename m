From: "lopsided98" <lopsided98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/systems: use correct config for armv7l-hf-multiplatform
Date: Sun, 07 Oct 2018 19:13:10 +0000
Message-ID: <47980.c427678712@nixpkgs.nixlore.dev>
In-Reply-To: <47980@nixpkgs.nixlore.dev>
References: <47980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47980#issuecomment-427678712
X-GitHub-Login: lopsided98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Another problem (somewhat related to @volth's) caused by the incorrect value of `hostPlatform.system` is that this command fails:
```
# nix-build '<nixpkgs>' --arg localSystem '(import <nixpkgs/lib>).systems.examples.armv7l-hf-multiplatform' -A stdenv
error: a 'armv7a-linux' is required to build '/nix/store/jmzm5rw1w0jsi6gnf093ki827nwyzffp-stdenv.drv', but I am a 'aarch64-linux'
```
I've needed this in order to get armv7l packages on aarch64 (I have an armv7l remote builder that actually builds the packages, but I wanted to run them on an aarch64). A workaround is to use `{ system = "armv7l-linux"; }` for `localSystem`, but there is no good reason the first command should not work.
