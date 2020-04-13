From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Which Chromium flavors to build on Hydra?
Date: Mon, 13 Apr 2020 16:37:57 +0000
Message-ID: <82443.c612978922@nixpkgs.nixlore.dev>
In-Reply-To: <82443@nixpkgs.nixlore.dev>
References: <82443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/82443#issuecomment-612978922
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> E.g. one interesting possibility to look into would be to enable `disable-accelerated-video-decode` and `disable-accelerated-video-encode` by default. If that works as expected this shouldn't break any existing setups, even with `ignore-gpu-blacklis`

How about this: 
```
chromium-vaapi = callPackage ../applications/networking/browsers/chromium ((config.chromium or {}) // { useVaapi = true; });
chromium = chromium-vaapi.override { commandLineArgs = "--disable-accelerated-video-decode --disable-accelerated-video-encode"; };
```
`chromium-vaapi` and `chromium` should only have different wrappers so no rebuilds required!
