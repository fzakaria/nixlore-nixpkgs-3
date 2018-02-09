From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_00/12]_fwupd:_1.0.1_=E2=86=92_1.0.4?=
Date: Fri, 09 Feb 2018 20:47:51 +0000
Message-ID: <32751.c364561529@nixpkgs.nixlore.dev>
In-Reply-To: <32751@nixpkgs.nixlore.dev>
References: <32751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32751#issuecomment-364561529
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, for some reason using this (1.0.4) as well at least on master (1.0.1) doesn't seem to find updates.

Logs show messages like:

```
/var/lib/fwupd/remotes.d/lvfs/metadata.xml.gz file: cannot process file of type text/plain
```

Which is strange, considering:
```shell
$ file /var/lib/fwupd/remotes.d/lvfs/metadata.xml.gz
/var/lib/fwupd/remotes.d/lvfs/metadata.xml.gz: gzip compressed data, from Unix
```

------
Oh! Searching on upstream's github it appears you've discussed this and we need to update gcab, maybe?

https://github.com/hughsie/fwupd/issues/318#issuecomment-346962118
