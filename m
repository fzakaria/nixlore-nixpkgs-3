From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/xserver: add option to install custom xkb layouts
Date: Sat, 26 Jan 2019 13:15:41 +0000
Message-ID: <47764.c457830287@nixpkgs.nixlore.dev>
In-Reply-To: <47764@nixpkgs.nixlore.dev>
References: <47764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47764#issuecomment-457830287
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

An idea I have is to mark packages that use `xkeyboard_config` as being either essential or not. If it's marked as essential, it will get the patched version. You have this comment in the code:

```nix
    # Only the following packages are necessary to set
    # a custom layout anyway:
```

I'm wondering how you determined this list of packages, they're the ones we'd mark as essential.
