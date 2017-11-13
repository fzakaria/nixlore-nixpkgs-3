From: "florianjacob" <florianjacob@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] Improvements for Prosody
Date: Mon, 13 Nov 2017 10:59:42 +0000
Message-ID: <31006.rc150505691@nixpkgs.nixlore.dev>
In-Reply-To: <31006.rc148170044@nixpkgs.nixlore.dev>
References: <31006@nixpkgs.nixlore.dev> <31006.rc148170044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31006#discussion_r150505691
X-GitHub-Login: florianjacob
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/xmpp/prosody/default.nix b/pkgs/servers/xmpp/prosody/default.nix
> @@ -1,6 +1,10 @@
> [...]
> +, withLibevent ? true, luaevent ? null
> +, withZlib ? true, luazlib ? null
> +, withDBI ? true, luadbi ? null
> +, withExtraLibs ? [ ]
> +, withCommunityModules ? [ ] }:
>  
>  assert withLibevent -> luaevent != null;
>  assert withZlib -> luazlib != null;

Tried to do some research on the topic. With `withExtraLibs`, you only need this to add community modules:
```
nixpkgs.config.packageOverrides = pkgs: {
  prosody = pkgs.prosody.override {
    withCommunityModules = [ "auth_pam" ];
    withExtraLibs = [ lua51Packages.luaposix ];
  };
};
```

Without it, you need to use `overrideAttrs` to create a custom package to add the new libs on top of the default ones,
as `libs` is no package option (if I understood it right). And then assign that custom package to the prosody service.
```
environment.systemPackages = [
  (pkgs.emacs.overrideAttrs (oldAttrs: {
    name = "prosody-with-mods";
    withCommunityModules = [ "auth_pam" ];
    libs = oldAttrs.libs ++ lua51Packages.luapam;
  }))
];
# hypothetical module option which does not exist yet
services.prosody.pkg = pkgs.prosody-with-mods;
```

So it could be made to work without that extra option, I guess.
But from a user's perspective, the first one looks much easier to me. But again, I have no experience with customizing packages.
