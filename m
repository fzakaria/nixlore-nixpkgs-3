From: "jb55" <jb55@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Packaging Unity3D
Date: Sat, 24 Oct 2015 19:58:13 +0000
Message-ID: <10452.c150845912@nixpkgs.nixlore.dev>
In-Reply-To: <10452@nixpkgs.nixlore.dev>
References: <10452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10452#issuecomment-150845912
X-GitHub-Login: jb55
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After doing some more research, the reason why our chromium-sandbox works is because it doesn't need setuid, it uses a user namespace sandbox (check about://sandbox) and also see [here](https://chromium.googlesource.com/chromium/src/+/master/docs/linux_sandboxing.md) for different chromium sandboxing methods.

I was able to get Unity running by copying over chromium-sandbox from the chromium package. Unfortunately libcef still checks to see if the setuid bit is set so I could only [run it](http://jb55.com/s/unity-nixos.png) from a non /nix/store directory.
