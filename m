From: "omasanori" <omasanori@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos.timezone: set TZ to :/etc/localtime
Date: Mon, 12 Oct 2020 12:13:31 +0000
Message-ID: <23078.c707082895@nixpkgs.nixlore.dev>
In-Reply-To: <23078@nixpkgs.nixlore.dev>
References: <23078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23078#issuecomment-707082895
X-GitHub-Login: omasanori
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@flokli It appearently works with Python 3.7 on NixOS 20.03:

```python
[nix-shell:~]$ ls -l /etc/localtime
lrwxrwxrwx 1 root root 24 Oct 12 06:33 /etc/localtime -> /etc/zoneinfo/Asia/Tokyo

[nix-shell:~]$ TZ=UTC python
Python 3.7.6 (default, Dec 18 2019, 19:23:55)
[GCC 9.2.0] on linux
Type "help", "copyright", "credits" or "license" for more information.
>>> import os
>>> import time
>>> os.environ['TZ']
'UTC'
>>> time.tzset()
>>> time.tzname
('UTC', 'UTC')
>>> time.strftime('%X %x %Z')
'12:08:22 10/12/20 UTC'
>>> os.environ['TZ'] = ':/etc/localtime'
>>> time.tzset()
>>> time.tzname
('JST', 'JST')
>>> time.strftime('%X %x %Z')
'21:08:45 10/12/20 JST'
>>>
```
(JST: Japan Standard Time; same as Asia/Tokyo and its offset from UTC is +09:00)
