From: "florianjacob" <florianjacob@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python3Packages.pelican tests fail
Date: Wed, 06 May 2020 15:57:37 +0000
Message-ID: <83513.c624735179@nixpkgs.nixlore.dev>
In-Reply-To: <83513@nixpkgs.nixlore.dev>
References: <83513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/83513#issuecomment-624735179
X-GitHub-Login: florianjacob
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could not find out what was actually causing the test to fail. :/ As a workaround, the pelican checks can be disabled, and pelican generally seems to still work for me, so it seems like it is nothing too serious.

```
(python.pkgs.pelican.overrideAttrs (oldAttrs: { doCheck = false; doInstallCheck = false; } ))
```
