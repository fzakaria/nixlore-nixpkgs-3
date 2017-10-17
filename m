From: "bmabsout" <bmabsout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wireless interface not showing up for ralink usb
Date: Tue, 17 Oct 2017 08:06:14 +0000
Message-ID: <30422.c337151601@nixpkgs.nixlore.dev>
In-Reply-To: <30422@nixpkgs.nixlore.dev>
References: <30422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30422#issuecomment-337151601
X-GitHub-Login: bmabsout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This worked thank you! But shouldn't this be on by default? also I tried this hoping it works but it didn't
```
system.requiredKernelConfig = with config.lib.kernelConfig; [
    (isYes "RT2800USB_RT53XX")
];
```
