From: "DamienCassou" <DamienCassou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Eclipse SDK doesn't contain JUnit anymore
Date: Fri, 06 Nov 2015 14:30:23 +0000
Message-ID: <10844.c154422903@nixpkgs.nixlore.dev>
In-Reply-To: <10844@nixpkgs.nixlore.dev>
References: <10844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10844#issuecomment-154422903
X-GitHub-Login: DamienCassou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried adding `jdt` but without success:
``` nix
eclipse =
  let plugins =
    callPackage <nixpkgs/pkgs/applications/editors/eclipse/plugins.nix> {};
  in
    (eclipses.eclipseWithPlugins {
             eclipse = eclipses.eclipse_sdk_45;
             plugins = [plugins.eclemma plugins.jdt];
     });
```
