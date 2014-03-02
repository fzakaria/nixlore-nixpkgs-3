From: "wavewave" <wavewave@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: glibc: include libnss_sss.so
Date: Sun, 02 Mar 2014 21:26:22 +0000
Message-ID: <1868.c36467580@nixpkgs.nixlore.dev>
In-Reply-To: <1868@nixpkgs.nixlore.dev>
References: <1868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1868#issuecomment-36467580
X-GitHub-Login: wavewave
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, it becomes more clear after reading the following article:
http://www.gnu.org/software/libc/manual/html_node/Adding-another-Service-to-NSS.html#Adding-another-Service-to-NSS
So we need to have sssd package first of all, and expose the libnss_sss.so.2 to dynamic linker somehow. Currently, for example, ssh seems to use getpwuid so it does not work on my cluster system. Then, after installing sssd, for ssh, should I use `LD_LIBRARY_PATH` directing to libnss_sss.so.2 which I want to avoid as a solution?
