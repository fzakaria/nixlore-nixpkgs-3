From: "01mf02" <01mf02@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Enchant fails to find aspellWithDicts dictionaries
Date: Sat, 16 Sep 2017 14:04:23 +0000
Message-ID: <29429.c329970273@nixpkgs.nixlore.dev>
In-Reply-To: <29429@nixpkgs.nixlore.dev>
References: <29429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29429#issuecomment-329970273
X-GitHub-Login: 01mf02
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd love to help you, but I have just started using NixOS two days ago and do not yet know how to integrate your proposed change into my system.
I downloaded your new `aspell-with-dicts.nix` to `/etc/nixos` and added the following to my `configuration.nix`:

~~~
  nixpkgs.config.packageOverrides = pkgs : {
    aspellWithDicts = (import ./aspell-with-dicts.nix);
  };
~~~

But `nixos-rebuild switch` gave me:

    error: value is a function while a set was expected, at /etc/nixos/configuration.nix:64:6                           

Line 64 is:

~~~
  environment.systemPackages = with pkgs; [
# ...
# now comes line 64:
    (aspellWithDicts (ps : with ps; [ cs de en fr it ]))
# ...
]
~~~

If you could show me how to do this most efficiently (possibly without needing to clone nixpkgs or rebuilding my whole system ^^), I would be most grateful! :)
