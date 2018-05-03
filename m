From: "DeltaEvo" <DeltaEvo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: Oni (react based IDE)
Date: Thu, 03 May 2018 18:24:03 +0000
Message-ID: <38231.c386391109@nixpkgs.nixlore.dev>
In-Reply-To: <38231@nixpkgs.nixlore.dev>
References: <38231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/38231#issuecomment-386391109
X-GitHub-Login: DeltaEvo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```bash
git clone https://github.com/onivim/oni
cd oni

nix-shell -p python x11 xorg.libxkbfile pkgconfig electron yarn nodejs-8_x

# bs-platform is a big module and it needs to compile a lot of things, it's only used when you're working with ocaml, so we remove it :)
yarn remove bs-platform
node_modules/.bin/electron-rebuild -v $(electron --version)
yarn build
rm node_modules/electron/dist/electron

# Very ugly
ln -s $(which electron) node_modules/electron/dist/

# You can launch it now with
yarn launch
```

If you want you can "install" it in your node global with
```bash
yarn link
```
You can setup your node global directory to be in your user home with https://github.com/sindresorhus/guides/blob/master/npm-global-without-sudo.md
