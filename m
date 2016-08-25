From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: "Print Test Page" in GNOME results in error
Date: Thu, 25 Aug 2016 14:35:13 +0000
Message-ID: <17990.c242409857@nixpkgs.nixlore.dev>
In-Reply-To: <17990@nixpkgs.nixlore.dev>
References: <17990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17990#issuecomment-242409857
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I increased cups debug level with `sudo cupsctl LogLevel=debug2`. Didn't spot the problem.

Started system-config-printer again, now with `--debug` flag:
- delete printer
- add printer
- select "Print Test Page" results in

```
...
Printing default test page
Authentication pass: 1
Authentication: password callback set
1030: 'No such file or directory'
```
