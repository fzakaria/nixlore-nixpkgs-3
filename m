From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: When using Qt Creator: cannot find -lGL
Date: Mon, 17 Aug 2015 19:20:38 +0000
Message-ID: <9300.c131935079@nixpkgs.nixlore.dev>
In-Reply-To: <9300@nixpkgs.nixlore.dev>
References: <9300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9300#issuecomment-131935079
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe we can modify the mkspecs file in qtbase:

```
-QMAKE_LIBS_OPENGL       = -lGL
+QMAKE_LIBS_OPENGL       = -lGL -L${mesa_noglu}/lib
```

Mesa is already in the closure.
