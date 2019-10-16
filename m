From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Spidermonkey 60 bump
Date: Wed, 16 Oct 2019 14:17:31 +0000
Message-ID: <71174.rc335503612@nixpkgs.nixlore.dev>
In-Reply-To: <71174.patch.18d7929e95a7@nixpkgs.nixlore.dev>
References: <71174@nixpkgs.nixlore.dev> <71174.patch.18d7929e95a7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71174#discussion_r335503612
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -344,6 +344,7 @@ mapAliases ({
>    speedtest_cli = speedtest-cli;  # added 2015-02-17
>    spice_gtk = spice-gtk; # added 2018-02-25
>    spice_protocol = spice-protocol; # added 2018-02-25
> +  spidermonkey_52 = throw "deprecrated 2019-10-16: use spidermonkey_60 instead";

I'm not sure I like these messages formatted like this.
It's confusing to people, was `spidermonkey_52` deprecated that date or did nixpkgs do this?

```suggestion
  spidermonkey_52 = throw "spidermonkey_52 has been removed. Please use spidermonkey_60 instead."; # added 2019-10-16
```
