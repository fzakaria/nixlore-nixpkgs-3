From: "tobiasBora" <tobiasBora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cannot compile gnutls (ftp problem)
Date: Tue, 28 Nov 2017 19:37:22 +0000
Message-ID: <32147.c347639175@nixpkgs.nixlore.dev>
In-Reply-To: <32147@nixpkgs.nixlore.dev>
References: <32147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32147#issuecomment-347639175
X-GitHub-Login: tobiasBora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you very much for the workaround !

And I don't know if it can help, but I tried to debug it, and I found where is the "problem". Here are the commands that curl send (you can try them using `telnet ftp.gnutls.org ftp`):

```
USER anonymous
PASS ftp@example.com
PWD
CWD gcrypt
CWD gnutls
CWD v3.5
PASV

```

And nothing happened after `PASV`. BUT, if you add a single command `PWD` before the  `PASV`, it works great:

```
USER anonymous
PASS ftp@example.com
PWD
CWD gcrypt
CWD gnutls
CWD v3.5
PWD
PASV

```
