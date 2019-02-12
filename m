From: "tilpner" <tilpner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fetchzip should be able to unzip password-protected files
Date: Tue, 12 Feb 2019 10:12:53 +0000
Message-ID: <55631.c462699425@nixpkgs.nixlore.dev>
In-Reply-To: <55631@nixpkgs.nixlore.dev>
References: <55631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/55631#issuecomment-462699425
X-GitHub-Login: tilpner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For anyone encountering this issue before someone can PR a solution:

```nix
(fetchzip { url = http://localhost:8000/foo.zip; sha256 = "0yg8xvc1rw0aarx625hkfk72f71bm9ksnh1iikpmxdlha2l2mv81"; }).overrideAttrs(o: { UNZIP = "-P foo"; })
```
