From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix qgroundcontrol configure stage
Date: Mon, 23 May 2016 21:33:56 +0000
Message-ID: <15655.c221103103@nixpkgs.nixlore.dev>
In-Reply-To: <15655@nixpkgs.nixlore.dev>
References: <15655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15655#issuecomment-221103103
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Try doing this:

```
  preConfigure = "cd build";
  qmakeFlags = [ "../qgroundcontrol.pro" ];
  installPhase = ''
    cd ..
    ...
```
