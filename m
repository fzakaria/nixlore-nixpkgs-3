From: "dermetfan" <dermetfan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: 1 dependencies couldn't be built when nixos-rebuild
Date: Tue, 12 Sep 2017 15:48:51 +0000
Message-ID: <28099.c328895519@nixpkgs.nixlore.dev>
In-Reply-To: <28099@nixpkgs.nixlore.dev>
References: <28099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/28099#issuecomment-328895519
X-GitHub-Login: dermetfan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm running into this issue on the latest unstable (`18.03pre115166.1b1fc65505`).
```
building path(s) ‘/nix/store/1ji2c9wfnrzyj10rh8qrm3w3dl7i9r4d-flash_player_npapi_linux.x86_64.tar.gz’
trying https://fpdownload.adobe.com/get/flashplayer/pdc/26.0.0.151/flash_player_npapi_linux.x86_64.tar.gz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
  0 72.3M    0 17026    0     0  17026      0  1:14:17 --:--:--  1:14:17 30512
curl: (22) The requested URL returned error: 404 Not Found
error: cannot download flash_player_npapi_linux.x86_64.tar.gz from any mirror
builder for ‘/nix/store/i06rgkxy9iqic58f13gj65qjs5170rp5-flash_player_npapi_linux.x86_64.tar.gz.drv’ failed with exit code 1
cannot build derivation ‘/nix/store/54qvshym40r2x84c1jbby6i3zzdsxi76-flashplayer-26.0.0.151.drv’: 1 dependencies couldn't be built
```
I checked the download URL and indeed it answers:

---

<h1>Not Found</h1>

The requested URL /get/flashplayer/pdc/26.0.0.151/flash_player_npapi_linux.x86_64.tar.gz was not found on this server.

---

The URL used before #28051 does not work either. Maybe it's Adobe?
