From: "jgeerds" <jgeerds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qtox updated
Date: Fri, 21 Aug 2015 19:14:43 +0000
Message-ID: <9388.c133534942@nixpkgs.nixlore.dev>
In-Reply-To: <9388@nixpkgs.nixlore.dev>
References: <9388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9388#issuecomment-133534942
X-GitHub-Login: jgeerds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@akaWolf you can simplify this:

```
    mv $out/bin/qtox $out/bin/qtox-wrapped
    makeWrapper $out/bin/qtox-wrapped $out/bin/qtox \
      --prefix QT_PLUGIN_PATH : ${qt5.svg}/lib/qt5/plugins
```

better:

```
wrapProgram $out/bin/qtox \
  --prefix QT_PLUGIN_PATH : ${qt5.svg}/lib/qt5/plugins
```
