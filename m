From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: steam: libgcrypt11 url not working
Date: Wed, 24 Feb 2016 13:43:52 +0000
Message-ID: <13363.c188260046@nixpkgs.nixlore.dev>
In-Reply-To: <13363@nixpkgs.nixlore.dev>
References: <13363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/13363#issuecomment-188260046
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Try this:
```
git clone git://github.com/NixOS/nixpkgs
cd nixpkgs
git remote add channels git://github.com/NixOS/nixpkgs-channels
git fetch channels
git reset --hard channels/nixos-unstable
git cherry-pick <PATCH1> <PATCH2> ...
nix-build -A steam
```
This should build a Steam version with updated Steam Runtime and place a `result` symlink in the current directory. Needed patches are (in proper order):
```
9525abdeec4129de158369d323c673fa19c5fa64
b64192744a985a5214fb249565bef0841936d4ae
```
