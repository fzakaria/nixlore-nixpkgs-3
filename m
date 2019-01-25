From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: openssl package doesn't install pkg-config files
Date: Fri, 25 Jan 2019 02:03:31 +0000
Message-ID: <54489.c457428786@nixpkgs.nixlore.dev>
In-Reply-To: <54489@nixpkgs.nixlore.dev>
References: <54489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/54489#issuecomment-457428786
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You can get openssl in your PKGCONFIG_PATH like this:

```
nix-shell -p pkgconfig openssl --run 'echo $PKG_CONFIG_PATH'
```
