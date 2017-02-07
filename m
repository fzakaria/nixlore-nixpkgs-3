From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Installation of proprietary software
Date: Tue, 07 Feb 2017 11:45:33 +0000
Message-ID: <22517.c277975675@nixpkgs.nixlore.dev>
In-Reply-To: <22517@nixpkgs.nixlore.dev>
References: <22517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22517#issuecomment-277975675
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Try using `steam-run` -- it gives fairly close environment to the one used by Steam for games which is often also good enough for various proprietary applications. Install it:

```
environment.systemPackages = [ (steam.override { nativeOnly = true; newStdcpp = true; }).run ];
```

, where `nativeOnly` sets it to use native NixOS libraries instead of pre-built Steam ones, and `newStdcpp` pulls new C++ ABI. Use:

```
> steam-run ./proprietary-binary
```
