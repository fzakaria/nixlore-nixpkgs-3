From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ardour: add ardour 6 and make it the default
Date: Tue, 26 May 2020 16:47:51 +0000
Message-ID: <88950.rc430560392@nixpkgs.nixlore.dev>
In-Reply-To: <88950@nixpkgs.nixlore.dev>
References: <88950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88950#discussion_r430560392
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/ardour/ardour5.nix b/pkgs/applications/audio/ardour/ardour5.nix
> @@ -0,0 +1,165 @@
> [...]
> +, liblo
> +, libogg
> +, librdf_raptor
> +, librdf_rasqal
> +, libsamplerate
> +, libsigcxx
> +, libsndfile
> +, libusb

`libusb` is an alias (which we don't allow in packages). It is aliased to `libusb1`, so that might fix borg's discontent (at least about using aliases):

```suggestion
, libusb1
```
