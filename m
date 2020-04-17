From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] acme-dns: init at 0.8
Date: Fri, 17 Apr 2020 18:16:45 +0000
Message-ID: <83474.rc410392245@nixpkgs.nixlore.dev>
In-Reply-To: <83474.rc410383043@nixpkgs.nixlore.dev>
References: <83474@nixpkgs.nixlore.dev> <83474.rc410383043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83474#discussion_r410392245
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/pebble/default.nix b/pkgs/tools/admin/pebble/default.nix
> @@ -1,26 +1,27 @@
> [...]
>      owner = "letsencrypt";
>      repo = pname;
>      rev = version;
> -    sha256 = "10g6ivdxxp3632wk0gvmp75v9x668kchhmlczbsq8qnsc8sb8pwf";
> +    sha256 = "1piwzzfqsdx6s2niczzp4mf4r3qn9nfdgpn7882g52cmmm0vzks2";
>    };
>  
> +  modSha256 = "0n5s5y2gnz4lrla7a52lgmnzkqda1dblhnmv069zcvdfwmf79ac9";

I remember why now: `buildGoPackage` doesn't support the official Go module dependency infrastructure at all, which seems unfortunate, although not a blocker in this case. What confuses me is that there was no vendored `deps.nix` even before 4e408d9d11d71fd8e0a15121bda7d58f1bdcc507...
