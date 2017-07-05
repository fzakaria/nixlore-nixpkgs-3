From: "pbogdan" <pbogdan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: phpfpm 'No input file specified.' in /home/... directories
Date: Wed, 05 Jul 2017 14:11:41 +0000
Message-ID: <27108.c313114732@nixpkgs.nixlore.dev>
In-Reply-To: <27108@nixpkgs.nixlore.dev>
References: <27108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27108#issuecomment-313114732
X-GitHub-Login: pbogdan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's likely because the service is running with `ProtectHome=true` option:

```
$ sudo systemctl cat phpfpm-www-data.service | grep ProtectHome   
ProtectHome=true 
```

See https://www.freedesktop.org/software/systemd/man/systemd.exec.html#ProtectHome= for details on the option and https://github.com/NixOS/nixpkgs/pull/22154 which appears to have introduced this.
