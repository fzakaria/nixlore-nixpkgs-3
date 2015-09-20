From: "cstrahan" <cstrahan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Broadcom drivers don't compile with linuxPackages_4_2
Date: Sun, 20 Sep 2015 18:51:28 +0000
Message-ID: <9948.c141820820@nixpkgs.nixlore.dev>
In-Reply-To: <9948@nixpkgs.nixlore.dev>
References: <9948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9948#issuecomment-141820820
X-GitHub-Login: cstrahan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@aaronlevin 

Ah, you might want to try removing this line from your config:

```
networking.enableB43Firmware = true;
```

My understanding is that B43 is an alternative implementation, which might be conflicting with broadcom-sta on your machine. Aside from that line, your configuration looks similar to mine.
