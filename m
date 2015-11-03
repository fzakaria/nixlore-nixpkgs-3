From: "cleverca22" <cleverca22@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/apache-httpd: SSL requests fail in PHP because of missing certificates
Date: Tue, 03 Nov 2015 10:25:22 +0000
Message-ID: <10703.c153309012@nixpkgs.nixlore.dev>
In-Reply-To: <10703@nixpkgs.nixlore.dev>
References: <10703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10703#issuecomment-153309012
X-GitHub-Login: cleverca22
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the same problem exists in services.phpfpm

```
systemd.services.phpfpm.environment.SSL_CERT_FILE = "/etc/ssl/certs/ca-bundle.crt";
```

and the above doesn't fix it
i was able to fix it by copying php-recommended.ini from the php package and making the following change, then using services.phpfpm.phpIni = ./php-recommended.ini;

```
[openssl]
openssl.cafile=/etc/ssl/certs/ca-bundle.crt
```

but now i have to manually keep that version in-sync with php if any security/compat changes happen
