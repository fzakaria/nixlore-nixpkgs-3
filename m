From: "cx405" <cx405@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: printing hplip: - hp-toolbox (HP Device Manager) broken, needs pkg depends
Date: Sun, 08 Apr 2018 20:35:34 +0000
Message-ID: <37857.c379580463@nixpkgs.nixlore.dev>
In-Reply-To: <37857@nixpkgs.nixlore.dev>
References: <37857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/37857#issuecomment-379580463
X-GitHub-Login: cx405
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@bkchr Thanks, it didn't help. The hp ppd worked for me even without sip fix, but this is because I manually installed the printer via CUPS IP interface. It was possible, because the printer has own printserver and talks via local ip. The applications from hp-* chain are still broken, but now they miss Dbus. Scanning is broken as well.

```
$ scanimage -L
No scanners were identified.
```

On deb-based distributions, I would pull hplip and then use HP toolbox (hp-toolbox) to detect, add and test the whole printer/scanner/fax.
