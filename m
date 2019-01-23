From: "klntsky" <klntsky@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] create_ap: init at 0.4.6
Date: Wed, 23 Jan 2019 22:23:31 +0000
Message-ID: <54000.rc250396404@nixpkgs.nixlore.dev>
In-Reply-To: <54000.rc250374874@nixpkgs.nixlore.dev>
References: <54000@nixpkgs.nixlore.dev> <54000.rc250374874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54000#discussion_r250396404
X-GitHub-Login: klntsky
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/create_ap/default.nix b/pkgs/tools/networking/create_ap/default.nix
> @@ -0,0 +1,90 @@
> [...]
> +, useHaveged ? false
> +
> +# nmcli is not required for create_ap.
> +# (defaulting to true because it is very likely already present)
> +, useNetworkManager ? true
> +
> +# You only need this if 'iw' can not recognize your adapter
> +, useWirelessTools ? false }:

Turning on haveged by default is controversial (see https://wiki.archlinux.org/index.php/Haveged for more info). The user should enable it manually if security implications of doing so are acceptable, I think.

With all options set to true:
```
/nix/store/149px6aax70jaqzxkh26886582hkka39-create_ap-0.4.6       429072544
```

w/o haveged:
```
/nix/store/dnvmi1sfgydw06644d07j02bgzi340sy-create_ap-0.4.6       428923280
```

w/o haveged & wirelesstools:

```
/nix/store/p1b8wcl5d0csy2ka7v13wgxhrzrf46nv-create_ap-0.4.6       428466552
```
