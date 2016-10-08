From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sxhkd-unstable: init at 2016-08-29
Date: Sat, 08 Oct 2016 17:01:57 +0000
Message-ID: <19350.c252435967@nixpkgs.nixlore.dev>
In-Reply-To: <19350@nixpkgs.nixlore.dev>
References: <19350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19350#issuecomment-252435967
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just put it inside the meta set e.g.:

```
meta = with stdenv.lib; {
  description = "Simple X hotkey daemon (git version)";
  inherit (src.meta) homepage;
  license = licenses.bsd2;
  platforms = platforms.linux;
};
```

The rest looks good as far as I can tell :wink:
