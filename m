From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vogl: init at 2016-05-13
Date: Thu, 23 Mar 2017 08:50:13 +0000
Message-ID: <24002.c288653788@nixpkgs.nixlore.dev>
In-Reply-To: <24002@nixpkgs.nixlore.dev>
References: <24002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24002#issuecomment-288653788
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

looks fine to except that one shared object is located in bin:
```
$ find /nix/store/cjb971c4k5jkzrcrav59z9grljlvgdln-vogl-2016-05-13
/nix/store/cjb971c4k5jkzrcrav59z9grljlvgdln-vogl-2016-05-13
/nix/store/cjb971c4k5jkzrcrav59z9grljlvgdln-vogl-2016-05-13/nix-support
/nix/store/cjb971c4k5jkzrcrav59z9grljlvgdln-vogl-2016-05-13/nix-support/propagated-native-build-inputs
/nix/store/cjb971c4k5jkzrcrav59z9grljlvgdln-vogl-2016-05-13/bin
/nix/store/cjb971c4k5jkzrcrav59z9grljlvgdln-vogl-2016-05-13/bin/voglgen64
/nix/store/cjb971c4k5jkzrcrav59z9grljlvgdln-vogl-2016-05-13/bin/vogltest64
/nix/store/cjb971c4k5jkzrcrav59z9grljlvgdln-vogl-2016-05-13/bin/libvogltrace64.so # <- that guy looks suspicious
/nix/store/cjb971c4k5jkzrcrav59z9grljlvgdln-vogl-2016-05-13/bin/voglbench64
/nix/store/cjb971c4k5jkzrcrav59z9grljlvgdln-vogl-2016-05-13/bin/vogleditor64
/nix/store/cjb971c4k5jkzrcrav59z9grljlvgdln-vogl-2016-05-13/bin/vogl64
/nix/store/cjb971c4k5jkzrcrav59z9grljlvgdln-vogl-2016-05-13/bin/ktxtool64
/nix/store/cjb971c4k5jkzrcrav59z9grljlvgdln-vogl-2016-05-13/bin/glxspheres64
```
