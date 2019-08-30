From: "alexarice" <alexarice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] colmap: init at 3.5
Date: Fri, 30 Aug 2019 13:09:27 +0000
Message-ID: <67759.r282020750@nixpkgs.nixlore.dev>
In-Reply-To: <67759@nixpkgs.nixlore.dev>
References: <67759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67759#pullrequestreview-282020750
X-GitHub-Login: alexarice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Qt apps need to use qt's mkDerivation instead of `stdenv.mkDerivation`. Otherwise you get errors like 
```
qt.qpa.plugin: Could not find the Qt platform plugin "xcb" in ""
```
