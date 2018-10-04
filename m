From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/83] tree-wide: /var/run -> /run [WIP]
Date: Thu, 04 Oct 2018 07:21:21 +0000
Message-ID: <47856.r161473775@nixpkgs.nixlore.dev>
In-Reply-To: <47856@nixpkgs.nixlore.dev>
References: <47856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47856#pullrequestreview-161473775
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From man shells(5):

```
       /etc/shells  is  a text file which contains the full pathnames of valid
       login shells.  This file is consulted by chsh(1) and  available  to  be
       queried by other programs.
       Be aware that there are programs which consult this file to find out if
       a user is a normal user; for example, FTP daemons traditionally  disal‐
       low access to users with shells not included in this file.
```

This could lock out users that have the old `/var/run` right?
