From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Provide options for storing secrets outside the Nix store
Date: Mon, 04 Jan 2021 11:29:41 +0000
Message-ID: <24288.c753922425@nixpkgs.nixlore.dev>
In-Reply-To: <24288@nixpkgs.nixlore.dev>
References: <24288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24288#issuecomment-753922425
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**UPDATE**: For Vault it's not the optimal solution, but this approach can be suitable for other services that have secrets in (somewhat) arbitary places in the config file *BUT* can not load multiple config files.

-----


For hashicorp Vault here's a PR that lets you upload the config via NixOps or use any path.
https://github.com/NixOS/nixpkgs/pull/107323

I don't think I've seen this approach before.
Example config:

```nix
{ config, ... }:
{
  services.vault.storageConfig = ''connection_url = "${somethingSensitive}"'';
  services.vault.configPath = "/run/keys/vault.hcl";
  users.users.vault.extraGroups = ["keys"];
  deployment.keys."vault.hcl" = {
    text = config.services.vault.configText;
    user = "vault";
  };
}
```

Note, vault storageConfig isn't _super_ sensitive because a leak isn't supposed to affect confidentiality or integrity, but it will affect availability and accountability.
