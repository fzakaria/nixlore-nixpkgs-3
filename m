From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Graphics state is broken after resume from suspend-to-RAM
Date: Sat, 07 Mar 2015 12:24:09 +0000
Message-ID: <6692.c77687236@nixpkgs.nixlore.dev>
In-Reply-To: <6692@nixpkgs.nixlore.dev>
References: <6692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6692#issuecomment-77687236
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would expect that something around the graphic driver stack is causing it. I see a potentially problematic message during suspend:

```
[drm:stop_ring [i915]] *ERROR* render ring : timed out trying to stop ring
```

`/var/log/X.0.log` might show more interesting things, and I also suspect that setting `services.xserver.videoDrivers = [ "intel" ];` might get you a better X driver and solve this.
