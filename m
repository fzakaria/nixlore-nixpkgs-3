From: "ivankovnatsky" <ivankovnatsky@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cryptomator: init at 1.5.13
Date: Mon, 04 Jan 2021 14:30:35 +0000
Message-ID: <83434.c754007627@nixpkgs.nixlore.dev>
In-Reply-To: <83434@nixpkgs.nixlore.dev>
References: <83434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83434#issuecomment-754007627
X-GitHub-Login: ivankovnatsky
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

tried to mount with webdav:

```log
Caused by: org.cryptomator.frontend.webdav.mount.Mounter$CommandFailedException: No mounting strategy found.
        at org.cryptomator.frontend.webdav.mount.FallbackMounter.mount(FallbackMounter.java:15)
        at org.cryptomator.frontend.webdav.servlet.WebDavServletController.mount(WebDavServletController.java:102)
        at org.cryptomator.common.vaults.WebDavVolume.mount(WebDavVolume.java:66)
        ... 12 common frames omitted
```
----

forgive my ignorance, do i understand it right that we don't package in AppImage format due to fuse issues? i see that arch package it in AppImage: https://aur.archlinux.org/cgit/aur.git/tree/PKGBUILD?h=cryptomator, no problem.
