From: "zoechi" <zoechi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [Feature] Implement programs.fish.enableCompletion
Date: Thu, 07 Nov 2024 07:53:13 +0000
Message-ID: <73264.c2461545884@nixpkgs.nixlore.dev>
In-Reply-To: <73264@nixpkgs.nixlore.dev>
References: <73264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/73264#issuecomment-2461545884
X-GitHub-Login: zoechi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm rather new to Nix and Fish.
I would expect that something like (https://discourse.nixos.org/t/how-to-use-completion-fish-with-home-manager/23356/4)

```sh
xdg.configFile."fish/completions/nix.fish".source = "${pkgs.nix}/share/fish/vendor_completions.d/nix.fish";
```

would be executed for every added package when 

[programs.fish.vendor.completions.enable](https://search.nixos.org/options?channel=unstable&from=0&size=50&sort=relevance&type=packages&query=programs.fish) is `true` (which should be `true` by default when fish is installed) and `${pkgs.xxx}/share/fish/vendor_completions.d/xxx.fish` exists.
