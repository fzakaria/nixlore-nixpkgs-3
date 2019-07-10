From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Run NixOS tests on Darwin
Date: Wed, 10 Jul 2019 15:23:32 +0000
Message-ID: <64578.c510108533@nixpkgs.nixlore.dev>
In-Reply-To: <64578@nixpkgs.nixlore.dev>
References: <64578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/64578#issuecomment-510108533
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You probably only need to do something like this:

```
         { key = "qemu"; system.build.qemu = (import pkgs.path { system = builtins.currentSystem; }).qemu; }
```

Everything else should be part of the actual image.
