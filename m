From: "ivankovnatsky" <ivankovnatsky@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cryptomator: init at 1.5.13
Date: Tue, 05 Jan 2021 12:26:45 +0000
Message-ID: <83434.c754605087@nixpkgs.nixlore.dev>
In-Reply-To: <83434@nixpkgs.nixlore.dev>
References: <83434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83434#issuecomment-754605087
X-GitHub-Login: ivankovnatsky
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ewok i'm getting on vault unlock with webdav mount option enabled:

```
org.cryptomator.common.vaults.Volume$VolumeException: org.cryptomator.frontend.webdav.mount.Mounter$CommandFailedException: Command failed with exit code 2. Expected 0. Stderr: gio: dav://localhost:42427/Wa_yCITWjfQr/Cryptomator: volume doesn’t implement mount

	at org.cryptomator.common.vaults.WebDavVolume.mount(WebDavVolume.java:69)
...
	at java.base/java.util.concurrent.ThreadPoolExecutor.runWorker(ThreadPoolExecutor.java:1130)
	at java.base/java.util.concurrent.ThreadPoolExecutor$Worker.run(ThreadPoolExecutor.java:630)
	at java.base/java.lang.Thread.run(Thread.java:832)
Caused by: org.cryptomator.frontend.webdav.mount.Mounter$CommandFailedException: Command failed with exit code 2. Expected 0. Stderr: gio: dav://localhost:42427/Wa_yCITWjfQr/Cryptomator: volume doesn’t implement mount
...
	... 12 more
```

does it work for you?
