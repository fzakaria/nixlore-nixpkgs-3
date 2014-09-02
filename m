From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] start dhcpcd after network-interfaces
Date: Tue, 02 Sep 2014 09:08:35 +0000
Message-ID: <3899.c54125990@nixpkgs.nixlore.dev>
In-Reply-To: <3899@nixpkgs.nixlore.dev>
References: <3899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3899#issuecomment-54125990
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The interesting bit is:

```
Aug 31 14:19:54 euphemus dhcpcd[2218]: wifi0: removing interface
```

which comes from `stop_interface()` in dhcpcd.c. Apparently it's receiving a link delete event from the kernel or udev...
