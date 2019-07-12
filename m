From: "ejpcmac" <ejpcmac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: riot-desktop starts and just displays "Riot is misconfigured"
Date: Fri, 12 Jul 2019 11:30:26 +0000
Message-ID: <64543.c510852759@nixpkgs.nixlore.dev>
In-Reply-To: <64543@nixpkgs.nixlore.dev>
References: <64543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/64543#issuecomment-510852759
X-GitHub-Login: ejpcmac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As a workaround, I’ve put this in my personal overlay:

```nix
self: super:

{
  riot-web = super.riot-web.overrideAttrs (old : rec {
    installPhase = old.installPhase + ''
      cp $out/config.sample.json $out/config.json
    '';
}
```

This, however, overrides any user-defined configuration. Maybe the maintainers know for what the `conf` variable is used?
