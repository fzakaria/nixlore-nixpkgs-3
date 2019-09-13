From: "johnalotoski" <johnalotoski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Networkd cannot match interface types
Date: Fri, 13 Sep 2019 00:49:14 +0000
Message-ID: <49534.c531059246@nixpkgs.nixlore.dev>
In-Reply-To: <49534@nixpkgs.nixlore.dev>
References: <49534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/49534#issuecomment-531059246
X-GitHub-Login: johnalotoski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @andir, here is an attachment that contains a sequence of commands taken during the outage (arp-incomplete) and after normal networking resumed (arp-complete).  There is also a diff between them.  Each of the arp complete and incomplete files captured the following output:
```
systemctl list-units --all
systemctl status
ps -ejH
ps axjf
pstree -w -l 100
```
This was taken from a machine deployed at the commit in question.
[comparison.zip](https://github.com/NixOS/nixpkgs/files/3607937/comparison.zip)
