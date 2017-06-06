From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: enabled samba, but no smbpasswd/pdbedit exists
Date: Tue, 06 Jun 2017 09:53:14 +0000
Message-ID: <22435.c306437793@nixpkgs.nixlore.dev>
In-Reply-To: <22435@nixpkgs.nixlore.dev>
References: <22435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22435#issuecomment-306437793
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Do I need to install samba explicitly, even if I enabled the service and the services run?

yes, but if you think it doesn't make sense, you can send a PR that adds line like

```
  environment.systemPackages = [ config.services.samba.package ];
```
to samba module. So everyone, who enabled samba service will get the binaries in their PATH
