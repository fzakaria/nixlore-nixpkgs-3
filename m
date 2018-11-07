From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] steam: patch missing udev option
Date: Wed, 07 Nov 2018 23:03:16 +0000
Message-ID: <49367.c436810095@nixpkgs.nixlore.dev>
In-Reply-To: <49367@nixpkgs.nixlore.dev>
References: <49367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49367#issuecomment-436810095
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Aha! So @cleverca22 figured out that you need to

```
sudo rmmod uinput
sudo modprobe uinput
```

to reload uinput such that the change in this PR gets applied properly. After that my steam controller seems to work well without my other hacks.

I'm still a bit confused, because I undid the PR change again and rebuilt, reloaded uinput, but I still have the ACL's now.

Now we can either do this fix in the steam package itself, or we can use the new `hardware.steam-hardware.enable` option to fix the udev rule via `services.udev.extraRules`. I think I'd prefer the latter, such that we can keep steam unchanged from upstream.
