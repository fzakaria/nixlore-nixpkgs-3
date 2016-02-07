From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opensmtpd: 5.7.3p1 -> 5.7.3p2
Date: Sun, 07 Feb 2016 02:04:49 +0000
Message-ID: <12850.c180913147@nixpkgs.nixlore.dev>
In-Reply-To: <12850@nixpkgs.nixlore.dev>
References: <12850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12850#issuecomment-180913147
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The man page for `sendmail` does not mention any `--help` command line option. Its usage is:

```
sendmail [-tv] [-F name] [-f from] to ...
```

So it may be the case that the segmentation fault is related do the unexpected `--help` option.

On my system it seems that

```
$ ./result/bin/sendmail --help
```

just waits for some input from the command line. `control-d` ends it.

Does it work with the current version (`opensmtp-5.7.3p1`)?
