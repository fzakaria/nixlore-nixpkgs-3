From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] [WIP] Fix taffybar
Date: Tue, 08 May 2018 21:21:17 +0000
Message-ID: <40186.c387546354@nixpkgs.nixlore.dev>
In-Reply-To: <40186@nixpkgs.nixlore.dev>
References: <40186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40186#issuecomment-387546354
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Ericson2314 I've noticed that hooks are executed several times for propagated build inputs in some cases. For example:

```
$ nix-shell -A gtk3
(shell) $ echo $PKG_CONFIG_PATH | grep -o /nix/store/fg6asqlsnc0wnv9fj6zp29w9aadbm6ir-libffi-3.2.1-dev/lib/pkgconfig | wc -l
4
```

From a quick look at our source code this shouldn't happen because we keep track of traversed packages. `pkgconfig` setup hook looks fairly simple. Any ideas (sorry for asking, you was the first I had in mind whom to ask modern stdenv stuff :D)?
