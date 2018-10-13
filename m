From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] lutris: init at 0.4.18
Date: Sat, 13 Oct 2018 21:14:22 +0000
Message-ID: <42075.c429575821@nixpkgs.nixlore.dev>
In-Reply-To: <42075@nixpkgs.nixlore.dev>
References: <42075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42075#issuecomment-429575821
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While trying to install Portal 1:

```
WARNING  2018-10-13 23:05:43,893 [lutriswindow]:portal is not available
INFO     2018-10-13 23:05:57,276 [steam]:Data path for SteamApp 400 not found.
** (process:25779): WARNING **: 23:05:57.289: chrootenv doesn't stack!
** Message: 23:05:57.290: Requires Linux version >= 3.19 built with CONFIG_USER_NS
** (process:25781): ERROR **: 23:05:57.291: main: unshare: Operation not permitted
```

Which sounds pretty bad.. Seems like we don't have a chance for this to ever work reliably, because we need to run everything in a chroot to begin with.
