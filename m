From: "1000101" <1000101@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Connecting an Android MTP device fails
Date: Tue, 22 Oct 2019 11:52:17 +0000
Message-ID: <71509.c544925345@nixpkgs.nixlore.dev>
In-Reply-To: <71509@nixpkgs.nixlore.dev>
References: <71509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/71509#issuecomment-544925345
X-GitHub-Login: 1000101
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This sounds like a udev rules issue? Could you try adding this to your config:
> 
> ```
> services.udev.packages = [ pkgs.android-udev-rules ];
> ```

Same, the error persists, though my device is not covered by the android-udev-rules. Nevertheless, it's in /etc/udev/rules.d/69-libmtp.rules

```
ATTR{idVendor}=="2717", ATTR{idProduct}=="ff40", SYMLINK+="libmtp-%k", ENV{ID_MTP_DEVICE}="1", ENV{ID_MEDIA_PLAYER}="1"
```
