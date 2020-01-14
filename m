From: "tadfisher" <tadfisher@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] gradle2nix: init
Date: Tue, 14 Jan 2020 18:38:17 +0000
Message-ID: <77422.c574313394@nixpkgs.nixlore.dev>
In-Reply-To: <77422@nixpkgs.nixlore.dev>
References: <77422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77422#issuecomment-574313394
X-GitHub-Login: tadfisher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like everything built fine except `ma1sd`:

```
A problem occurred configuring root project 'source'.
> Could not resolve all artifacts for configuration ':classpath'.
   > Could not resolve com.github.ben-manes:gradle-versions-plugin:0.21.0.
     Required by:
         project :
      > No cached version of com.github.ben-manes:gradle-versions-plugin:0.21.0 available for offline mode.
```

This is strange because it depends on version `0.27.0` and `gradle2nix` resolved that correctly. I'll try and reproduce here.
