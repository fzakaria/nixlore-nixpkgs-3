From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sshuttle: 0.71 -> 0.73
Date: Sun, 10 Jan 2016 23:08:19 +0000
Message-ID: <12269.c170403987@nixpkgs.nixlore.dev>
In-Reply-To: <12269@nixpkgs.nixlore.dev>
References: <12269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12269#issuecomment-170403987
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It was actually more complicated because the new sshuttle is now a real python package so I had to shuffle things around. There was a bug in the setup.py which is now fixed in 0.74.

~~The latest push now works for me on Darwin.~~

I had the homebrew version installed. I'm still getting the following issue:

```
$ sshuttle -r modulo.zimbatm.com -v 0.0.0.0/0
Starting sshuttle proxy.
[local sudo] Password:
/nix/store/1h0nxpssfndnyyxxcj10hirqxvl5rx6h-python-2.7.11/bin/python2.7: can't open file 'sshuttle': [Errno 2] No such file or directory
fatal: ['sudo', '-p', '[local sudo] Password: ', 'PYTHONPATH=/nix/store/p0j2g8zc2kf7vp3ix0dd05cl1z2lzpaw-python2.7-sshuttle-0.74/lib/python2.7/site-packages', '--', '/nix/store/1h0nxpssfndnyyxxcj10hirqxvl5rx6h-python-2.7.11/bin/python2.7', 'sshuttle', '-v', '--method', 'auto', '--firewall'] returned 2
```
