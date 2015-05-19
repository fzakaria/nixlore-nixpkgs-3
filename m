From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Login fails with lightdm
Date: Tue, 19 May 2015 15:29:02 +0000
Message-ID: <7902.c103551948@nixpkgs.nixlore.dev>
In-Reply-To: <7902@nixpkgs.nixlore.dev>
References: <7902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7902#issuecomment-103551948
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

But still, the cause seems to be in lightdm.

```
 (lightdm:1263): CRITICAL *: session_get_login1_session_id: assertion 'session != NULL' failed
```

I wondered, if restarting display-manager solved this, it could be due to wrong ordering in service startup (missing dependency).
