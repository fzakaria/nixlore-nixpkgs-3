From: "au-phiware" <au-phiware@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gnucash: No suitable backend for sqlite save files
Date: Tue, 12 May 2020 06:02:35 +0000
Message-ID: <57445.c627128901@nixpkgs.nixlore.dev>
In-Reply-To: <57445@nixpkgs.nixlore.dev>
References: <57445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/57445#issuecomment-627128901
X-GitHub-Login: au-phiware
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am trying to connect to a mysql database with gnucash-3.8b and I get an `No suitable backend was found for mysql://...` error.  Running with `--debug` I see:
```
* 15:05:49  INFO <qof.session  > [QofSessionImpl::load_backend] The provider providers access_method, file, but we're loading for access_method, mysql. Skipping.
```
I tried adding `libdbiDrivers` to the `buildInputs` but to no avail:
```
      (gnucash.overrideAttrs (oldAttrs: {
        buildInputs = oldAttrs.buildInputs ++ [ libdbiDrivers ];
      }))
```
## Technical details
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.39, NixOS, 20.03.1822.5adf2a6c116 (Markhor)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.2.2`
 - channels(root): `"nixos-20.03.1822.5adf2a6c116"`
 - channels(corin): `"nixpkgs-20.09pre225085.cfe68f2b68b"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

Please advise.
