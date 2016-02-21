From: "solson" <solson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fish_update_completions is broken
Date: Sun, 21 Feb 2016 06:47:56 +0000
Message-ID: <12822.c186761367@nixpkgs.nixlore.dev>
In-Reply-To: <12822@nixpkgs.nixlore.dev>
References: <12822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12822#issuecomment-186761367
X-GitHub-Login: solson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Within `bash`, the mere presence of the `man_db` package is enough to cause issues like this:

```
[scott@quark:~]$ man vim

[scott@quark:~]$ nix-shell -p man_db --run 'man vim'
man: can't open the manpath configuration file /etc/man_db.conf
```

This is the same problem #12097 was experiencing.
