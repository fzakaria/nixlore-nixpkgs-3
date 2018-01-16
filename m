From: "srhb" <srhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: services.phpfpm.phpOptions is ignored
Date: Tue, 16 Jan 2018 19:42:39 +0000
Message-ID: <33741.c358081029@nixpkgs.nixlore.dev>
In-Reply-To: <33741@nixpkgs.nixlore.dev>
References: <33741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/33741#issuecomment-358081029
X-GitHub-Login: srhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can you provide an example that demonstrates the issue? According to the module, the modified php.ini file is passed to php-fpm through `ExecStart` in the generated systemd `phpfpm-${pool}` unit:

```
ExecStart = "${cfg.phpPackage}/bin/php-fpm -y ${cfgFile} -c ${phpIni}";
```
