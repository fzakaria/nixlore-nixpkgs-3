From: "cressie176" <cressie176@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mesa 8.0.5 fails to build
Date: Thu, 29 Oct 2015 08:59:20 +0000
Message-ID: <10246.c152117399@nixpkgs.nixlore.dev>
In-Reply-To: <10246@nixpkgs.nixlore.dev>
References: <10246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10246#issuecomment-152117399
X-GitHub-Login: cressie176
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for your help. mesa installed with the clone of nixpkgs, however I had to disable the build-use-chroot = true due to #10663

However now I have a different issue. The reason I needed to install mesa was because it was a dependency of vips. After following the above instructions nix-env nolonger finds the vips package.

```
$ nix-env --query vips
error: selector ‘vips’ matches no derivations
```

The package exists in the cloned directory

```
$ find . -name vips
./pkgs/tools/graphics/vips
```

Do you know what I'm doing wrong? Sorry for all the newb questions.
