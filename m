From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firefoxPackages.tor-browser*, tor-browser-bundle: remove
Date: Fri, 10 Jan 2020 17:30:25 +0000
Message-ID: <77452.rc365346928@nixpkgs.nixlore.dev>
In-Reply-To: <77452.patch.1efaa03d95ec@nixpkgs.nixlore.dev>
References: <77452@nixpkgs.nixlore.dev> <77452.patch.1efaa03d95ec@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77452#discussion_r365346928
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -532,4 +532,9 @@ mapAliases ({
>  
>    # added 2019-10-28
>    gnatsd = nats-server;
> +
> +  # added 2020-01-10
> +  tor-browser-bundle = throw "use tor-browser-bundle-bin instead.";
> +  # added 2020-01-10
> +  tor-browser-unwrapped = throw "use tor-browser-bundle-bin instead.";

What if we set it up to issue a warning of some sort, and then automatically did the right thing? Also:

```suggestion
  tor-browser-unwrapped = throw "tor-browser-unwrapped was removed because it was out of date and inadequately maintained. Please use tor-browser-bundle-bin instead. See #77452.";
```
