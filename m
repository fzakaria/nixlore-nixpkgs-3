From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Lenovo Ideapad Z510 doesn't resume after suspend
Date: Thu, 08 Sep 2016 12:49:47 +0000
Message-ID: <18356.c245586425@nixpkgs.nixlore.dev>
In-Reply-To: <18356@nixpkgs.nixlore.dev>
References: <18356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18356#issuecomment-245586425
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@bjornfor No, I didn't, but this is still very bad UX.

As a workaround for now, I have

```
environment.etc."systemd/sleep.conf".text = lib.mkAfter ''
   SuspendState=freeze
'';
```

In that case suspend is disabled, which is still bad but better than periodic system hang.

Googling led me to think, that this is not NixOS specific, but kernel specific. I'm searching further...
