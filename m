From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] buildbot9 and plugins
Date: Fri, 26 Aug 2016 11:49:01 +0000
Message-ID: <17699.c242713296@nixpkgs.nixlore.dev>
In-Reply-To: <17699@nixpkgs.nixlore.dev>
References: <17699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17699#issuecomment-242713296
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

an idea is to have something like

```
let 
  plugins = ...
in buildPythonApplication {

  passthru = {
    inherit plugins;
  };
} 
```

in your expression for `buildbot`. You can then reach the plugins through `pkgs.buildbot.plugins`
