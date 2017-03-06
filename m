From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] clog-cli: init at 0.9.2
Date: Mon, 06 Mar 2017 12:35:06 +0000
Message-ID: <23551.rc104403317@nixpkgs.nixlore.dev>
In-Reply-To: <23551.rc104399319@nixpkgs.nixlore.dev>
References: <23551@nixpkgs.nixlore.dev> <23551.rc104399319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23551#discussion_r104403317
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/clog-cli/default.nix b/pkgs/development/tools/clog-cli/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +
> +  depsSha256 = "0czv190r6xhbw33l0jhlri6rgspxb8f6dakcamh52qr3z9m0xs2x";
> +
> +  meta = {
> +    description = "Generate changelogs from local git metadata";
> +    homepage = https://github.com/clog-tool/clog-cli;
> +    license = stdenv.lib.licenses.mit;
> +    platforms = stdenv.lib.platforms.linux;

Ok, in this case you can add the following line:

```
meta = {
  # ...
  maintainers = [stdenv.lib.maintainers.nthorne];
};
```

and add an entry for your github username to `lib/maintainers.nix`
