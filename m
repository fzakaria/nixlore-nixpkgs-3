From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd-tmpfiles /tmp cleanup surprises applications and cannot easily be overridden
Date: Mon, 04 May 2020 20:36:39 +0000
Message-ID: <86600.c623691825@nixpkgs.nixlore.dev>
In-Reply-To: <86600@nixpkgs.nixlore.dev>
References: <86600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/86600#issuecomment-623691825
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> these stay around for longer than 10 days, I wouldn't consider them temporary, but "state", or "runtime files"

They are certainly temp files, just that the application maintains them in subdirectories; it would create:

````
/tmp/ourservice/ourprogram-temp/tmpfile1
/tmp/ourservice/ourprogram-temp/tmpfile2
/tmp/ourservice/ourprogram-temp/...
```

and `tmpfile1` and `tmpfile2` would live somewhere between 1 second and 5 hours and then be deleted.

But that does not bump the `mtime`/`ctime` of `/tmp/ourservice`.
