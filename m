From: "eliasp" <eliasp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/stalwart: update module for 0.16/1.0+
Date: Mon, 14 Dec 2026 08:30:55 +0000
Message-ID: <552103.c7692390679@nixpkgs.nixlore.dev>
In-Reply-To: <552103@nixpkgs.nixlore.dev>
References: <552103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552103#issuecomment-7692390679
X-GitHub-Login: eliasp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261214083055.9Iw9QzOT-A-pZ-Y0uTptorNwo7jz6NALQF8o_Y5IbiA@z>

> Would it make sense to decouple services.stalwart.provision.enable from services.stalwart.admin.enable?

~~Starting to think this as well… I'm currently fighting a circular dependency in a plan for Stalwart Enterprise which can be applied to a completely fresh setup without an existing DB and it's starting to look like, we need something like a "bootstrap" or "admin" service which runs under certain conditions and can be used for object bootstrapping (incl. config reload) and providing access via `STALWART_RECOVERY_ADMIN`.~~

~~What I'm currently fighting with (still need to get a clearer picture to fully understand this):~~
- ~~my Enterprise license fails to load, since the license's hostname doesn't match my instance's hostname (which defaults to a dynamic hostname of the underlying instance)~~
- ~~setting `SystemSettings.defaultHostname` before `Enterprise.licenseKey` fails, since it requires `SystemSettings.defaultDomainId` to be set as well, but there are no domains yet, since domains depend on `memberTenantId` which requires a corresponding `Tenant`, which again seems to depend on `Enterprise.licenseKey` having been validated~~

~~There are probably a few details missing or things I'm not fully understanding yet, but in the end: Enterprise is not being enabled and it seems the only way around that is to make use of `Bootstrap.defaultHostname`, which requires running Stalwart in bootstrap mode:~~
```
✗ Update Bootstrap failed: Bootstrap: update failed for id singleton: Forbidden (forbidden)
    This operation is only allowed in bootstrap mode
```

~~I'll try to figure out the manual process for getting all this up & running and document it, so we can think about how to map this to a declaratively driven provisioning process.~~

…and it turns out: this was self-inflicted pain!
I had `services.stalwart.provision.reload = false;` in my config, since `--reload` was broken a while ago. After re-enabling it, everything just magically started working and my circular dependencies were simply resolved.
