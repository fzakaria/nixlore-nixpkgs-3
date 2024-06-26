From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: audit.log rotation
Date: Wed, 26 Jun 2024 20:30:58 +0000
Message-ID: <44059.c2192573301@nixpkgs.nixlore.dev>
In-Reply-To: <44059@nixpkgs.nixlore.dev>
References: <44059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/44059#issuecomment-2192573301
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i had a chance to look into this a little bit the other night

the `audit` package has had a major version bump and appears to require a few changes... i suggest we entirely overhaul the `services.audit` and `services.auditd` modules and merge them into one when we do the major version bump... but this is probably a bit of a bigger job and requires more expertise with the `audit` stack than i currently have

so what do we do in the meantime? at this very moment i suggest you add this configuration to your server:

```
{ config, pkgs, lib, ... }:
{
  environment.etc."audit/auditd.conf".text = ''
    num_logs = 5
  '';
}
```

and then restart the `auditd` service

---

so who has experience with `auditd` in the `4.x` series of releases? :thinking:
