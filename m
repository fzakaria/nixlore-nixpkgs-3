From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] steam: added documentation to nixpkgs manual
Date: Sun, 11 Dec 2016 10:22:09 +0000
Message-ID: <21047.c266274067@nixpkgs.nixlore.dev>
In-Reply-To: <21047@nixpkgs.nixlore.dev>
References: <21047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21047#issuecomment-266274067
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@xvapx Nope, and that's the problem.

Quick informal introduction: `steam-run` lets you run applications as if they were run inside of Steam, in FHS and with its runtime (that's what games usually expect). You can install `steam.run` and then do `steam-run ./foo`.

In my personal experience, it works way better when runtime is composed of native NixOS libraries (unlike Steam, which works way better with vanilla Runtime). You get it like this:

```
        (steam.override {
          nativeOnly = true;
          newStdcpp = true;
        }).run
```

@vcunat PoE runs nicely with it ^_^.
