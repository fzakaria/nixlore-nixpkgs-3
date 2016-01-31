From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: stdenv unpacking: Preserve timestamps when copying files breaks zipfiles
Date: Sun, 31 Jan 2016 21:01:42 +0000
Message-ID: <12663.c177609637@nixpkgs.nixlore.dev>
In-Reply-To: <12663@nixpkgs.nixlore.dev>
References: <12663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12663#issuecomment-177609637
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat tests are due to `setuptools` bump, which forces tests to be ran even if they don't exist. This is an issue on Python 3.x.

The failures with this change are related to our installation method using wheels. Basically we create a wheel (zip file) and then install it. That's the preferred Python way of doing binary installs. As an example see http://hydra.nixos.org/build/31373731/nixlog/1/raw
