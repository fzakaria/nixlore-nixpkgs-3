From: "eadwu" <eadwu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Does runInLinuxVM really need "kvm" in systemFeatures?
Date: Tue, 20 Aug 2019 20:10:41 +0000
Message-ID: <67079.c523175248@nixpkgs.nixlore.dev>
In-Reply-To: <67079@nixpkgs.nixlore.dev>
References: <67079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/67079#issuecomment-523175248
X-GitHub-Login: eadwu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you were to fix it without touching nixpkgs, you can copy the file over and fix the `runInLinuxVM` call there while redefining `runWithOverlay = (import ./file.nix {}).runWithOverlay;`. 

Patching it would probably need an arg (something like `enableKVM`) propagated throughout all the calls which defaults to `true` to maintain the current behavior.
