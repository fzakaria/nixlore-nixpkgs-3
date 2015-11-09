From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: TLP: Warning: tlp.service is not enabled
Date: Mon, 09 Nov 2015 13:11:07 +0000
Message-ID: <10919.c155057588@nixpkgs.nixlore.dev>
In-Reply-To: <10919@nixpkgs.nixlore.dev>
References: <10919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10919#issuecomment-155057588
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this is because of https://github.com/NixOS/nixpkgs/issues/1083 -- `tlp` internally runs `systemctl is-enabled tlp.service`, and it doesn't work on NixOS:

```
> systemctl is-enabled tlp.service
Failed to get unit file state for tlp.service: Too many levels of symbolic links
```
