From: "globin" <globin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodejs: add headers output
Date: Wed, 14 Mar 2018 12:25:25 +0000
Message-ID: <36910.c373002778@nixpkgs.nixlore.dev>
In-Reply-To: <36910@nixpkgs.nixlore.dev>
References: <36910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36910#issuecomment-373002778
X-GitHub-Login: globin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks as @zimbatm pointed out this is not needed, for yarn2nix's `mkYarnPackage` one can add:
```
  yarnPreBuild = ''
    mkdir -p $HOME/.node-gyp/${nodejs.version}
    echo 9 > $HOME/.node-gyp/${nodejs.version}/installVersion
    ln -sfv ${nodejs}/include $HOME/.node-gyp/${nodejs.version}
  '';
```
