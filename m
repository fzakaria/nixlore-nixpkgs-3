From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `who` and `w` doesn't show the X session and X consoles when using slim or SDDM for DM
Date: Tue, 04 Oct 2016 13:17:35 +0000
Message-ID: <19220.c251384888@nixpkgs.nixlore.dev>
In-Reply-To: <19220@nixpkgs.nixlore.dev>
References: <19220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19220#issuecomment-251384888
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Works for me:

```
$ w
 15:16:46 up 4 days, 18:27,  1 user,  load average: 0.51, 0.38, 0.34
USER     TTY        LOGIN@   IDLE   JCPU   PCPU WHAT
eelco    :0        Thu20   ?xdm?  10:16m  0.02s /nix/store/migghb7advw9a6hxi3vhyw2kyyxlyihx-bash-4.3-p46/bin/sh /nix/store/5qwgwd7i5sg3znhaa3kv91vkplax65p3-kde-workspace-4.11.14/bin/startkde

$ who
eelco    :0           2016-09-29 20:49
```

This is on KDE, maybe `kdm` updates utmp.
