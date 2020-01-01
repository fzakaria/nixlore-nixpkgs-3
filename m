From: "dudebout" <dudebout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Replace netcat-openbsd with libressl
Date: Wed, 01 Jan 2020 19:21:14 +0000
Message-ID: <39634.c570076889@nixpkgs.nixlore.dev>
In-Reply-To: <39634@nixpkgs.nixlore.dev>
References: <39634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39634#issuecomment-570076889
X-GitHub-Login: dudebout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note that this makes `netcat` hard to install from `nix-env` because it is provided in the `nc` output which is not part of `outputsToInstall`. A workaround is to use an overlay like:

```
self: super:
{
    netcat = super.libressl.overrideAttrs (oldAttrs: {
    meta = oldAttrs.meta // { outputsToInstall = [ "nc" ]; };
  });
}
```
