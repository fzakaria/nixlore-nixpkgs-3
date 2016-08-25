From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: "Print Test Page" in GNOME results in error
Date: Thu, 25 Aug 2016 15:05:29 +0000
Message-ID: <17990.c242421356@nixpkgs.nixlore.dev>
In-Reply-To: <17990@nixpkgs.nixlore.dev>
References: <17990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17990#issuecomment-242421356
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Running `system-config-printer` under strace found it:

```
2033  access("/usr/share/cups/data/testprint", R_OK) = -1 ENOENT (No such file or directory)
2033  access("/usr/share/cups/data/testprint.ps", R_OK) = -1 ENOENT (No such file or directory)
2033  access("/usr/local/share/cups/data/testprint", R_OK) = -1 ENOENT (No such file or directory)
2033  access("/usr/local/share/cups/data/testprint.ps", R_OK) = -1 ENOENT (No such file or directory)
2033  open("/usr/share/cups/data/testprint", O_RDONLY) = -1 ENOENT (No such file or directory)
```
