From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Suspend to RAM doesn't work with NVidia Prime / Thinkpad P1 Gen2
Date: Mon, 15 Jun 2020 02:40:06 +0000
Message-ID: <73494.c643871583@nixpkgs.nixlore.dev>
In-Reply-To: <73494@nixpkgs.nixlore.dev>
References: <73494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/73494#issuecomment-643871583
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I found that this helps: https://askubuntu.com/questions/512192/turn-monitor-back-on-after-xrandr/553944#553944

From the VT, run:

```sh
sudo chvt 7; sleep 3; xrandr --display :0.0 --auto
```

That turns the screen back on.

Isn't that what `nvidia-resume.service` from #73530 is supposed to do? It does a `chvt`, but no `xrandr`.

---

I see https://github.com/NixOS/nixpkgs/blob/9d0c3ffe6783d59b427d018e8341e0084737fde9/nixos/modules/hardware/video/nvidia.nix#L220-L224

Should something like that also be run upon resume?
