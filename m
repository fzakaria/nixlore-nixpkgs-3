From: "calbrecht" <calbrecht@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nodePackages.create-react-app doesn't work
Date: Mon, 01 Jun 2020 19:02:21 +0000
Message-ID: <88712.c637045752@nixpkgs.nixlore.dev>
In-Reply-To: <88712@nixpkgs.nixlore.dev>
References: <88712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/88712#issuecomment-637045752
X-GitHub-Login: calbrecht
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This works and is hacky at it's best ;) in `nixpkgs/pkgs/development/node-packages/default.nix`

```nix
{
create-react-app = super.create-react-app.override {
    preRebuild = ''
        substituteInPlace $(find -type f -name createReactApp.js) \
            --replace "path.join(root, 'yarn.lock')" "path.join(root, 'yarn.lock')); fs.chmodSync(path.join(root, 'yarn.lock'), 0o644"
    '';
};
}
```
