From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] skypeforlinux: fixing sha256
Date: Thu, 14 Dec 2017 15:05:15 +0000
Message-ID: <32667.c351736548@nixpkgs.nixlore.dev>
In-Reply-To: <32667@nixpkgs.nixlore.dev>
References: <32667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32667#issuecomment-351736548
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The only difference is that the new deb contains a new file `_gpgbuilder0`: https://gist.github.com/orivej/5598078f1bf643c88d7248d0b3c5227e. It is not part of the package data:
```
   Mode    User/Group     Size        Date       Filename
--------- -----/-----  -------- ---------------- ----------------
rw-r--r--     0/0             4 2017-11-16 16:16 debian-binary
rw-r--r--     0/0          3966 2017-11-16 16:16 control.tar.gz
rw-r--r--     0/0      72418468 2017-11-16 16:19 data.tar.xz
rw-r--r--     0/0           926 2017-11-22 08:39 _gpgbuilder
rw-r--r--     0/0          1017 2017-12-11 16:25 _gpgbuilder0
--------- -----/-----  -------- ---------------- ----------------
```
