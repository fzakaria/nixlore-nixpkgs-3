From: "seqizz" <seqizz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Intel i915: *ERROR* failed to enable link training
Date: Thu, 30 Jun 2022 08:09:42 +0000
Message-ID: <36392.c1170904698@nixpkgs.nixlore.dev>
In-Reply-To: <36392@nixpkgs.nixlore.dev>
References: <36392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/36392#issuecomment-1170904698
X-GitHub-Login: seqizz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just wanted to check in, I didn't see this problem for a while (or it was too rare that I didn't care). My current config is:
```
    kernelPackages = unstable.linuxPackages_latest;
    kernelParams = [
      "i915.enable_fbc=1"
      "i915.enable_guc=2"
      "i915.modeset=1"
      "video=eDP-1:1920x1200@60"
    ];
```
YMMV of course, looks like stars needs to be aligned correctly for one to be lucky.

// Edit: Nevermind looks like I jinxed it, now it started again 🤡
