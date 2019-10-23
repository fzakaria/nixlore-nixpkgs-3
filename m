From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: No radius option in compton configuration.
Date: Wed, 23 Oct 2019 13:10:22 +0000
Message-ID: <71738.c545435618@nixpkgs.nixlore.dev>
In-Reply-To: <71738@nixpkgs.nixlore.dev>
References: <71738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/71738#issuecomment-545435618
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In general not all settings are mapped to a nixos option, only the most common ones. This avoids clutter and makes the maintenance of modules a bit easier.

It's still possible to set other settings using either the `extraConfig` or `settings` options.
In this case you should be able to write

```
{
  services.compton.settings.shadow-radius = 12;
}
```
