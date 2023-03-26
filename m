From: "Enzime" <Enzime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: localtimed fails to set time zone
Date: Sun, 26 Mar 2023 08:28:12 +0000
Message-ID: <68489.c1484030107@nixpkgs.nixlore.dev>
In-Reply-To: <68489@nixpkgs.nixlore.dev>
References: <68489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/68489#issuecomment-1484030107
X-GitHub-Login: Enzime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I fixed my issues with `automatic-timezoned` (`automatic-timezoned.enable = true;`) by re-enabling the Geoclue2 demo agent:

```nix
{
  services.geoclue2.enableDemoAgent = lib.mkForce true;
}
```

Enabling GNOME or Pantheon disables the demo agent and removes it from the agent whitelist which is necessary for the NixOS `automatic-timezoned` service.
