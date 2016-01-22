From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: networking.nameservers should specify exactly what goes into resolve.conf
Date: Fri, 22 Jan 2016 20:09:14 +0000
Message-ID: <12550.c174033162@nixpkgs.nixlore.dev>
In-Reply-To: <12550@nixpkgs.nixlore.dev>
References: <12550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12550#issuecomment-174033162
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Specifying the name server in dhcpcd statically seems to fix it:

```
networking.dhcpcd.extraConfig = "static domain_name_servers=127.0.0.1"
```

I'm not sure if this is the right way, should this be documented in the manual?
