From: "timoleistner" <timoleistner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: tor-browser-bundle-bin 8.5.4 no longer available from mirrors
Date: Sun, 07 Feb 2021 14:35:37 +0000
Message-ID: <68546.c774684264@nixpkgs.nixlore.dev>
In-Reply-To: <68546@nixpkgs.nixlore.dev>
References: <68546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/68546#issuecomment-774684264
X-GitHub-Login: timoleistner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm still having the same problem mentioned by @hkjn.
Used same steps to reproduce, same error occurs.

```
nix-env -iA nixos.tor-browser-bundle-bin

installing 'tor-browser-bundle-bin-10.0.8'
these derivations will be built:
  /nix/store/1xzmsgvh39gcahwnm00xcdg5qfzhmyjj-torbrowser.desktop.drv
  /nix/store/zf77222kiyf0vzjaqp62ri89dsrbr4qh-tor-browser-linux64-10.0.8_en-US.tar.xz.drv
  /nix/store/8gq3ys7bpqq2indgrfyshxr1id8rz18l-tor-browser-bundle-bin-10.0.8.drv
building '/nix/store/1xzmsgvh39gcahwnm00xcdg5qfzhmyjj-torbrowser.desktop.drv'...
Running desktop-file validation
/nix/store/b61ybf18ny9wyrzg3100wcjh49r6p2fk-torbrowser.desktop/share/applications/torbrowser.desktop: hint: value item "Security" in key "Categories" in group "Desktop Entry" can be extended with another category among the following categories: Settings, or System
building '/nix/store/zf77222kiyf0vzjaqp62ri89dsrbr4qh-tor-browser-linux64-10.0.8_en-US.tar.xz.drv'...

trying https://dist.torproject.org/torbrowser/10.0.8/tor-browser-linux64-10.0.8_en-US.tar.xz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
curl: (22) The requested URL returned error: 404 Not Found
error: cannot download tor-browser-linux64-10.0.8_en-US.tar.xz from any mirror
builder for '/nix/store/zf77222kiyf0vzjaqp62ri89dsrbr4qh-tor-browser-linux64-10.0.8_en-US.tar.xz.drv' failed with exit code 1
cannot build derivation '/nix/store/8gq3ys7bpqq2indgrfyshxr1id8rz18l-tor-browser-bundle-bin-10.0.8.drv': 1 dependencies couldn't be built
error: build of '/nix/store/8gq3ys7bpqq2indgrfyshxr1id8rz18l-tor-browser-bundle-bin-10.0.8.drv' failed
```

More info:

```
nix run nixpkgs.nix-info -c nix-info -m

 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.89, NixOS, 20.09.2996.002c001ab6f (Nightingale)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.10`
 - channels(root): `"nixos-20.09.2996.002c001ab6f"`
 - channels(timo): `"home-manager-20.09"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
