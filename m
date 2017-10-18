From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Building images doesn't work with Nix 1.12 on NixOS
Date: Wed, 18 Oct 2017 23:08:48 +0000
Message-ID: <28768.c337753496@nixpkgs.nixlore.dev>
In-Reply-To: <28768@nixpkgs.nixlore.dev>
References: <28768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/28768#issuecomment-337753496
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For now, if you have a dud instance that isn't building images properly, try this after remounting your /nix/store read-write:

```
sudo find /nix/store -exec touch –a -m -d @1 {} \;
```

Still need to find time to make the proper patch to the image builder but the above seemed to fix my instance.
