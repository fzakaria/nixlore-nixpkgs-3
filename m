From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: MultiMC v0.6.2 fails to build with Qt 5.11
Date: Sat, 23 Jun 2018 00:41:10 +0000
Message-ID: <42387.c399616639@nixpkgs.nixlore.dev>
In-Reply-To: <42387@nixpkgs.nixlore.dev>
References: <42387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/42387#issuecomment-399616639
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Patching doesn't work, and calling the commit directly results in this.
```
Submodule 'libraries/quazip' (https://github.com/MultiMC/quazip.git) registered for path 'libraries/quazip'
error: key does not contain a section: .url
```
Not sure what to do.
If someone does fix this, please include `ln -sf $out/bin/MultiMC $out/bin/multimc` in `postInstall` to fix the desktop file.
