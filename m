From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [WIP] nixos: add environment.gnome3.enableExtensions
Date: Sun, 15 Dec 2024 17:43:25 +0000
Message-ID: <46433.c2543971973@nixpkgs.nixlore.dev>
In-Reply-To: <46433@nixpkgs.nixlore.dev>
References: <46433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46433#issuecomment-2543971973
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You would need to interpolate it with `${pkgs.gnomeExtensions.system-monitor.extensionUuid}`, otherwise the attribute set would contain something like the following:

```nix
{
  pkgs = {
    gnomeExtensions = {
      system-monitor = { extensionUuid = { key = "value"; }; };
      user-themes = { extensionUuid = { key = "value"; }; };
    };
  };
}
```

But I do not think there is a relation between the UUID and schema id for most extensions.

---

Also, I generally prefer generic options instead of creating specific options (in line with [RFC42](https://github.com/NixOS/rfcs/pull/42)). `enableExtensions` would probably be fine since we can just redirect it to `programs.gsettings.settings."org.gnome.shell".enabled-extensions` + `programs.gsettings.schemaPackages` once that is implemented. It would be harder to do that for random extensions without somehow keeping track of the UUID → package mapping.
