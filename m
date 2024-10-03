From: "yajo" <yajo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: localtimed fails to set time zone
Date: Thu, 03 Oct 2024 09:27:56 +0000
Message-ID: <68489.c2390942781@nixpkgs.nixlore.dev>
In-Reply-To: <68489@nixpkgs.nixlore.dev>
References: <68489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/68489#issuecomment-2390942781
X-GitHub-Login: yajo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Probably the problem is that [Mozilla shut down their geolocation service](https://gitlab.freedesktop.org/geoclue/geoclue/-/issues/186#note_2462494). But we use it: https://github.com/NixOS/nixpkgs/blob/98ef8c0167c42c661cab33b0d31538f531534710/nixos/modules/services/desktops/geoclue2.nix#L128

I found this alternative:

```nix
{
  services.tzupdate.enable = true;
}
```

It queries many endpoints, so it seems to work here.
