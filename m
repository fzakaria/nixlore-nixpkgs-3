From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qmidinet: 0.2.1 -> 0.4.1
Date: Sun, 22 May 2016 15:59:14 +0000
Message-ID: <15138.c220840022@nixpkgs.nixlore.dev>
In-Reply-To: <15138@nixpkgs.nixlore.dev>
References: <15138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15138#issuecomment-220840022
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I got a bit further (rebased this PR onto master), but it still failed:

```
$ nix-build -A QmidiNet
[...]
config.status: creating src/qmidinet.desktop
config.status: creating src/config.h

  QmidiNet 0.4.0

  Build target . . . . . . . . . . . . . . . . . . .: release

  ALSA MIDI support  . . . . . . . . . . . . . . . .: yes
  JACK MIDI support  . . . . . . . . . . . . . . . .: yes

  Install prefix . . . . . . . . . . . . . . . . . .: /nix/store/kipl6cp2zm7yp8cjzy1iya9vywd35h6p-qmidinet-0.4.0

Now type 'make', followed by 'make install' as root.

building
make flags: SHELL=/nix/store/4has5pbalamhkgx3qgjxm2cgbdi2h871-bash-4.3-p42/bin/bash    
Could not find qmake configuration file linux-g++.
Error processing project file: qmidinet.pro
Makefile:48: recipe for target 'qmidinet.mak' failed
make: *** [qmidinet.mak] Error 3
builder for ‘/nix/store/ddnk4nfcm5203jj06dry7390lxz384m2-qmidinet-0.4.0.drv’ failed with exit code 2
error: build of ‘/nix/store/ddnk4nfcm5203jj06dry7390lxz384m2-qmidinet-0.4.0.drv’ failed
```

@fpletz: Was that build without chroot? Just wondering since configure found qmake in /usr/bin/qmake.
