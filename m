From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] plasma-5: 5.16.5 -> 5.17.0
Date: Sun, 26 Jan 2020 20:35:50 +0000
Message-ID: <71232.c578540476@nixpkgs.nixlore.dev>
In-Reply-To: <71232@nixpkgs.nixlore.dev>
References: <71232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71232#issuecomment-578540476
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@nyanloutre I had a chance to look at this today. I needed to rebase onto `master` ([branch](https://github.com/ttuegel/nixpkgs/tree/plasma_update_5_17_0)) to fix an unrelated broken build. I'm now getting an error building `kwin`:

```
In file included from /nix/store/2pfj5rfcifmwc0db5jkydmhdcgkg5s3f-qtbase-5.12.6-dev/include/QtCore/qobject.h:54,
                 from /nix/store/2pfj5rfcifmwc0db5jkydmhdcgkg5s3f-qtbase-5.12.6-dev/include/QtCore/qiodevice.h:45,
                 from /nix/store/2pfj5rfcifmwc0db5jkydmhdcgkg5s3f-qtbase-5.12.6-dev/include/QtCore/qtextstream.h:43,
                 from /nix/store/2pfj5rfcifmwc0db5jkydmhdcgkg5s3f-qtbase-5.12.6-dev/include/QtCore/qdebug.h:49,
                 from /nix/store/2pfj5rfcifmwc0db5jkydmhdcgkg5s3f-qtbase-5.12.6-dev/include/QtCore/qloggingcategory.h:44,
                 from /nix/store/2pfj5rfcifmwc0db5jkydmhdcgkg5s3f-qtbase-5.12.6-dev/include/QtCore/QLoggingCategory:1,
                 from /build/kwin-5.17.0/build/plugins/qpa/logging.h:6,
                 from /build/kwin-5.17.0/plugins/qpa/eglhelpers.cpp:24:
/nix/store/2pfj5rfcifmwc0db5jkydmhdcgkg5s3f-qtbase-5.12.6-dev/include/QtCore/qmetatype.h:59:2: error: #error qmetatype.h must be included before any header file that defines Bool
   59 | #error qmetatype.h must be included before any header file that defines Bool
      |  ^~~~~
```

Have you seen this before?
