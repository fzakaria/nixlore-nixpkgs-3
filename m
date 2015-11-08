From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Qt 5.5 qtmultimedia has missing plugins (gstreamer)
Date: Sun, 08 Nov 2015 09:45:48 +0000
Message-ID: <10879.c154796087@nixpkgs.nixlore.dev>
In-Reply-To: <10879@nixpkgs.nixlore.dev>
References: <10879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10879#issuecomment-154796087
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Relevant snippet from qtmultimedia-opensource-src-5.5.0/qtmultimedia.pro:

```
    isEmpty(GST_VERSION) {
        contains(QT_CONFIG, gstreamer-0.10) {
            GST_VERSION = 0.10
        } else: contains(QT_CONFIG, gstreamer-1.0) {
            GST_VERSION = 1.0
        }
    }
    cache(GST_VERSION, set)
    !isEmpty(GST_VERSION):qtCompileTest(gstreamer) {
        qtCompileTest(gstreamer_photography)
        qtCompileTest(gstreamer_encodingprofiles)
        qtCompileTest(gstreamer_appsrc)
        qtCompileTest(linux_v4l)
    }
```

I'm not sure yet the proper way to set either GST_VERSION (directly) or through QT_CONFIG. It doesn't look like we have "qmakeFlags" in nixpkgs.

EDIT: typo.
