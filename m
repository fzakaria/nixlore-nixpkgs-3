From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] qt6: fix cross for most modules
Date: Thu, 31 Dec 2026 21:09:05 +0000
Message-ID: <550761.c8265487860@nixpkgs.nixlore.dev>
In-Reply-To: <550761@nixpkgs.nixlore.dev>
References: <550761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550761#issuecomment-8265487860
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OK so after another small fix to `qttranslations`, I ran:

```
nom build --keep-going -Lf. pkgsCross.aarch64-multiplatform.qt6.{qt3d,qt5compat,qtbase,qtcharts,qtconnectivity,qtdeclarative,qtgraphs,qtgrpc,qtmultimedia,qtquick3d,qtquick3dphysics,qtscxml,qtsensors,qtserialbus,qtserialport,qtshadertools,qtspeech,qtsvg,qttools,qttranslations,qtvirtualkeyboard,qtwayland}
```

With this PR, and the following PRs merged to a test branch:

- https://github.com/NixOS/nixpkgs/pull/607805
- https://github.com/NixOS/nixpkgs/pull/607801

And everything cross compiled!
