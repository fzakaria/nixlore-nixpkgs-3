From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: How to switch to latest kernel and importantly boot with it
Date: Thu, 12 Oct 2017 06:35:31 +0000
Message-ID: <30335.c336034494@nixpkgs.nixlore.dev>
In-Reply-To: <30335@nixpkgs.nixlore.dev>
References: <30335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30335#issuecomment-336034494
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You didn't add what I said. Try this "patch" to your config:

```
   -boot.kernelPackages = pkgs.linux_testing;
   +boot.kernelPackages = pkgs.linuxPackages_latest;
```
