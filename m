From: "wizeman" <wizeman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: update-locatedb.service cannot create /var/cache
Date: Thu, 14 Apr 2016 11:33:19 +0000
Message-ID: <14132.c209890002@nixpkgs.nixlore.dev>
In-Reply-To: <14132@nixpkgs.nixlore.dev>
References: <14132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14132#issuecomment-209890002
X-GitHub-Login: wizeman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have the same problem and see this in systemd's journal:

```
update-locatedb-start[5731]: /nix/store/(...)-findutils-4.4.2/bin/updatedb: line 278: /var/cache/locatedb.n: Read-only file system
```

The systemd service seems to have been defined like this:

```
ReadWriteDirectories=/var/cache/locatedb
ReadOnlyDirectories=/
```

So it seems that `ReadWriteDirectories` is not being correctly specified.
