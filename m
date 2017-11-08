From: "lukateras" <lukateras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mpdas: init at 0.4.4
Date: Wed, 08 Nov 2017 19:51:15 +0000
Message-ID: <31398.c342938559@nixpkgs.nixlore.dev>
In-Reply-To: <31398@nixpkgs.nixlore.dev>
References: <31398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31398#issuecomment-342938559
X-GitHub-Login: lukateras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, `/etc` is probably better as Nix store is read-only. There is `CONFIG` variable for that:

```
makeFlags = [ "CONFIG=/etc" "DESTDIR=" "PREFIX=$(out)" ];
```
