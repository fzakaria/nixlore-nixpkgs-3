From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Replace Bazaar with Breezy
Date: Fri, 20 Mar 2020 23:56:43 +0000
Message-ID: <80740.c601958307@nixpkgs.nixlore.dev>
In-Reply-To: <80740@nixpkgs.nixlore.dev>
References: <80740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/80740#issuecomment-601958307
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

flatpak-builder just added native support for Breezy: https://github.com/flatpak/flatpak-builder/pull/333

It is great that we can reduce the amount of Python 2 usage but I am concerned about the increase of closure size:

```ShellSession
$ nix path-info -f . -Sh breezy bazaar
/nix/store/lg6kkxdnv495qhinxk46xykvqf8g1j4h-bazaar-2.7.0          	 135.9M
/nix/store/yf2d3xpzhi9zb1w3fyy8ry6iv0czyrcw-python3.7-breezy-3.0.2	 634.7M
```
