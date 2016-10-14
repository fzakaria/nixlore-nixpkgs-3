From: "commandodev" <commandodev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: RescueTime doesn't work due to SSL CA certificates
Date: Fri, 14 Oct 2016 08:42:18 +0000
Message-ID: <18314.c253742649@nixpkgs.nixlore.dev>
In-Reply-To: <18314@nixpkgs.nixlore.dev>
References: <18314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18314#issuecomment-253742649
X-GitHub-Login: commandodev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ocharles did you fix this? Or just symlink the crt file?

**edit** I did:

``` bash
mkdir -p /usr/share/rescuetime/
cd /usr/share/rescuetime
ln -s  /etc/ssl/certs/ca-bundle.crt curl-ca-bundle.crt
```
