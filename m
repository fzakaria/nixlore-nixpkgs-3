From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: busybox fsck breaks NixOS's fsck handling logic
Date: Tue, 08 May 2018 12:25:28 +0000
Message-ID: <40174.c387384888@nixpkgs.nixlore.dev>
In-Reply-To: <40174@nixpkgs.nixlore.dev>
References: <40174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/40174#issuecomment-387384888
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A **workaround** is to replace the line

```bash
fsck $fsckFlags "$device" 
```

by

```bash
fsck.ext4 $fsckFlags "$device" 
```

to directly invoke the fsck for your file system type (in my case `ext4)` without the generic `fsck` wrapper.

---

But we should really find out what the fsck wrapper is doing wrong. What code is running here, is this wrapper from `busybox` as suggested by the error message?
