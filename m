From: "rongcuid" <rongcuid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: firmware-linux-nonfree has no `iwlwifi-ucode-6000-6.ucode`
Date: Mon, 19 Oct 2015 23:12:02 +0000
Message-ID: <10491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10491
X-GitHub-Login: rongcuid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It comes only with `iwlwifi-ucode-6000-4.ucode`, which causes my kernel to complain for two minuites trying with `6`, then `5`, and finally `4`. When it is trying, I get no network access on my laptop, which is quite unacceptable.

I actually have almost the same problem as https://bugs.launchpad.net/ubuntu/+source/systemd/+bug/1398458

A solution is proposed there:

```
 SUBSYSTEM=="firmware", ACTION=="add", ATTR{loading}="-1"
```

in udev rules. However, I did not find the correct way to add this yet

---
GitHub: https://github.com/NixOS/nixpkgs/issues/10491
