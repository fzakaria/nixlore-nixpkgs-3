From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Carnix: 0.8 -> 0.9
Date: Mon, 25 Feb 2019 15:42:39 +0000
Message-ID: <50923.c467060102@nixpkgs.nixlore.dev>
In-Reply-To: <50923@nixpkgs.nixlore.dev>
References: <50923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50923#issuecomment-467060102
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

:cry: 

Thank you for your work!

Could you please also explain: what should the `default.nix` file look like to work with Cargo.nix _and_ contain some `meta`?

Something like this?

```nix
{ stdenv, defaultCrateOverrides, fetchFromGitHub }:

((import ./Cargo.nix).pijul {}).override {
  crateOverrides = defaultCrateOverrides // {
    pijul = attrs: rec {
      name = "pijul-${version}";
      version = "0.11.0";

      meta = with stdenv.lib; {
        description = "A distributed version control system";
        homepage = https://pijul.org;
        license = with licenses; [ gpl2Plus ];
        maintainers = [ maintainers.gal_bolle ];
        platforms = platforms.all;
      };
    };
  };
```
