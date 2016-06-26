From: "vandenoever" <vandenoever@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] kdepim: init at 16.04.2
Date: Sun, 26 Jun 2016 20:42:26 +0000
Message-ID: <16519.c228621584@nixpkgs.nixlore.dev>
In-Reply-To: <16519@nixpkgs.nixlore.dev>
References: <16519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16519#issuecomment-228621584
X-GitHub-Login: vandenoever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These packages need qtwebkit: kdepimlibs, messagelib, kdepim, libksieve. They might all work with

```
  cmakeFlags = [ "-DQTWEBENGINE_EXPERIMENTAL_OPTION=True" ];
```

but then qtwebengine is needed.
