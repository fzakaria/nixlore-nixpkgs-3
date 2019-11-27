From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] flat-remix-icon-theme: init at 20191018
Date: Wed, 27 Nov 2019 18:20:32 +0000
Message-ID: <57659.rc351437247@nixpkgs.nixlore.dev>
In-Reply-To: <57659.patch.8b2e1676ba9a@nixpkgs.nixlore.dev>
References: <57659@nixpkgs.nixlore.dev> <57659.patch.8b2e1676ba9a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57659#discussion_r351437247
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/icons/flat-remix-icon-theme/default.nix b/pkgs/data/icons/flat-remix-icon-theme/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +    done
> +  '';
> +
> +  meta = with stdenv.lib; {
> +    description = "Flat remix is a pretty simple icon theme inspired on material design";
> +    homepage = https://drasite.com/flat-remix;
> +    license = with licenses; [ gpl3 ];
> +    platforms = platforms.all;

```suggestion
    platforms = platforms.linux;
```
Let's avoid the filesystem normalisation problem causing the hash mismatch on Darwin.
Plus upstream advertise this as a Linux icon theme anyway :)
