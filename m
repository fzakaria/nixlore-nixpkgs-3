From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xcowsay: Init at 1.5
Date: Sat, 01 Feb 2020 20:08:17 +0000
Message-ID: <79024.c581064787@nixpkgs.nixlore.dev>
In-Reply-To: <79024@nixpkgs.nixlore.dev>
References: <79024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79024#issuecomment-581064787
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It appears the code was made at least partially compatible:

* https://github.com/nickg/xcowsay/commit/4c815256abbceb704e3dbe363defc81f68167e71
* https://github.com/nickg/xcowsay/commit/e8aaf61cab5c6e2b5aaa219a5b692ecc1564f5db
* https://github.com/nickg/xcowsay/commit/b248c779680a810a22987759e295a67b414841a2

But the configure script has GTK2 hardcoded:

https://github.com/nickg/xcowsay/blob/ef6944a0ff7fe8271f546f857454d45d90e53725/configure.ac#L34

Would you mind trying to replace it with `gtk+-3.0` and adding `autoreconfHook` to `nativeBuildInputs`?
