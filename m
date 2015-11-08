From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Qt 5.5 qtmultimedia has missing plugins (gstreamer)
Date: Sun, 08 Nov 2015 09:35:56 +0000
Message-ID: <10879.c154794553@nixpkgs.nixlore.dev>
In-Reply-To: <10879@nixpkgs.nixlore.dev>
References: <10879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10879#issuecomment-154794553
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looking at the build log. Qt 5.4 says:

```
Checking for openal... no
Checking for gstreamer... yes
Checking for gstreamer_photography... no
Checking for gstreamer_encodingprofiles... yes
Checking for gstreamer_appsrc... yes
Checking for linux_v4l... yes
Checking for resourcepolicy... no
```

Whereas Qt 5.5 says:

```
Checking for openal... no
/tmp/nix-build-qtmultimedia-5.5.0.drv-0/qtmultimedia-opensource-src-5.5.0/qtmultimedia.pro:28: Variable GST_VERSION is not defined.
Checking for resourcepolicy... no
```

Adding pkgconfig to buildInputs doesn't change the qt55 build log (still complains about missing GST_VERSION).
