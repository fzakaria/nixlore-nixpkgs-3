From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS: switch-to-configuration script does not correctly add a boot entry when executed standalone
Date: Sun, 14 Feb 2021 10:42:29 +0000
Message-ID: <82851.c778759499@nixpkgs.nixlore.dev>
In-Reply-To: <82851@nixpkgs.nixlore.dev>
References: <82851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/82851#issuecomment-778759499
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just found this issue, and this has been bugging me for months that `./result/bin/switch-to-configuration boot` (and `switch`) does not configure the boot loader!

I looks like it was clearly intended to:

```
$ ./result/bin/switch-to-configuration --help
Usage: ./result/bin/switch-to-configuration [switch|boot|test]

switch:       make the configuration the boot default and activate now
boot:         make the configuration the boot default
test:         activate the configuration, but don't make it the boot default
dry-activate: show what would be done if this configuration were activated
```
