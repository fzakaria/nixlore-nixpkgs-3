From: "0x57e11a" <0x57e11a@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/stalwart: update module for 0.16/1.0+
Date: Mon, 14 Dec 2026 22:19:51 +0000
Message-ID: <552103.c7715811628@nixpkgs.nixlore.dev>
In-Reply-To: <552103@nixpkgs.nixlore.dev>
References: <552103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552103#issuecomment-7715811628
X-GitHub-Login: 0x57e11a
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Would it make sense to decouple services.stalwart.provision.enable from services.stalwart.admin.enable?
> 
> Currently using the provisioning also forces you to set `services.stalwart.admin.enable` which will set `STALWART_RECOVERY_ADMIN`. [The stalwart documentation itself says to](https://stalw.art/docs/auth/authorization/administrator/#first-and-recovery-administrators) "remove the variable once a regular administrator exists.".
> This recovery admin also doesn't seem to have ip restrictions. So using the provisioning currently leaves a very privileged account permanently enabled.

not a bad idea! may be able to change it so that the behavior looks like:
- custom admin user (adding a new option): use it
- no custom admin, stalwart fallback admin enabled: use it
- and maybe: no custom or stalwart fallback admin: when stalwart starts, it starts with a randomly generated really long fallback admin username and password, changing on every start, that gets used by stalwart-provision? will have to see how that would work (ie. where to store it securely. probably next to the database in a dir owned by the stalwart user)
