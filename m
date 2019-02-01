From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: common-updater-scripts: incorrect handling of latest nix's hash mismatch messages
Date: Fri, 01 Feb 2019 12:51:04 +0000
Message-ID: <54962.c459712825@nixpkgs.nixlore.dev>
In-Reply-To: <54962@nixpkgs.nixlore.dev>
References: <54962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/54962#issuecomment-459712825
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Alternatively, if the build fails, I think we could do something like:

```
nix-hash --flat --base32 --type sha256 $(nix-instantiate -A "$attr.src" --json --eval --strict)
```
