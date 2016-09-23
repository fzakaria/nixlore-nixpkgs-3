From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Having a swap file delays boot by 20 seconds
Date: Fri, 23 Sep 2016 19:56:27 +0000
Message-ID: <18891.c249287628@nixpkgs.nixlore.dev>
In-Reply-To: <18891@nixpkgs.nixlore.dev>
References: <18891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18891#issuecomment-249287628
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe it's enough to add a check for `.size` in where the resumeDevices list is is built:

https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/system/boot/stage-1.nix#L200-L203
