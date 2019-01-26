From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ecryptfs: mount: No such file or directory
Date: Sat, 26 Jan 2019 22:26:17 +0000
Message-ID: <27574.c457871170@nixpkgs.nixlore.dev>
In-Reply-To: <27574@nixpkgs.nixlore.dev>
References: <27574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27574#issuecomment-457871170
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This has never been fixed to my knowledge, and as of ae002fe44e96b868c62581e8066d559ca2179e01, the issue still exists.
```
$ ecryptfs-mount-private 
Enter your login passphrase:
Inserted auth tok with sig [e2823a3a35e1ca08] into the user session keyring
mount: No such file or directory
```

Furthermore, the patch originally provided by @obadz above no longer works: it breaks PAM so that no user can log in.
