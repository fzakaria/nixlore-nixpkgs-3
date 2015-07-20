From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Staging merge
Date: Mon, 20 Jul 2015 12:31:52 +0000
Message-ID: <8844.c122870087@nixpkgs.nixlore.dev>
In-Reply-To: <8844@nixpkgs.nixlore.dev>
References: <8844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8844#issuecomment-122870087
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat It's the hash! d253b3d changes the hash of some Qt dependency. During configure, Qt determines the link flags for Postgre like this:

```
unix|mingw {
    LIBS += $$QT_LFLAGS_PSQL
    !contains(LIBS, .*pq.*):LIBS += -lpq
    QMAKE_CXXFLAGS *= $$QT_CFLAGS_PSQL
} else {
    !contains(LIBS, .*pq.*):LIBS += -llibpq -lws2_32 -ladvapi32
}
```

That's right; Qt adds `-lpq` to the link flags _unless_ they already contain the string `pq`. This was destined to fail at random when the hash of some dependency changed to include `pq`. The solution is to manually override this flag selection. A patch for that (plus some other potential problems I found) is on its way.
