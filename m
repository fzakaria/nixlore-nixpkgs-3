From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Manual networking on NixOS install
Date: Sun, 28 May 2017 16:32:01 +0000
Message-ID: <26186.c304525290@nixpkgs.nixlore.dev>
In-Reply-To: <26186@nixpkgs.nixlore.dev>
References: <26186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/26186#issuecomment-304525290
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You can use `nixos-rebuild` without internet connection like this:

```
# source: https://github.com/nixos-users/wiki/wiki/FAQ#how-can-i-disable-the-binary-cache-and-build-everything-locally
nixos-rebuild switch --option binary-caches ""
```

This of course assumes, that no new packages are installed.
Apart from that you should have also access to `dhcpcd` and `ip` to manually configure the network.
