From: "twhitehead" <twhitehead@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Set zip_safe to false for python to avoid: "ZIP does not support timestamps before 1980"
Date: Fri, 21 May 2021 20:38:01 +0000
Message-ID: <270.c846245996@nixpkgs.nixlore.dev>
In-Reply-To: <270@nixpkgs.nixlore.dev>
References: <270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/270#issuecomment-846245996
X-GitHub-Login: twhitehead
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There are several closed tickets with this issue, so noting this on a few of them in case it interests someone. Was looking through the zipfile.py [source code](https://github.com/python/cpython/blob/main/Lib/zipfile.py) and happened to notice this
```
        if not strict_timestamps and date_time[0] < 1980:
            date_time = (1980, 1, 1, 0, 0, 0)
        elif not strict_timestamps and date_time[0] > 2107:
            date_time = (2107, 12, 31, 23, 59, 59)
```
Looks like the default is strict_timestamps=True
```
    def from_file(cls, filename, arcname=None, *, strict_timestamps=True):
```
Could be a reasonable thing to patch I think.
