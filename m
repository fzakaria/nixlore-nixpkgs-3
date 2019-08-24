From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] Allow changing xdg-user-dirs with environment.etc
Date: Sat, 24 Aug 2019 13:34:11 +0000
Message-ID: <67389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67389
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Motivation
Now you will be able to include the following to your `configuration.nix` to change the default directories:

```nix
{
  environment.etc."xdg/user-dirs.defaults".text = ''
    DESKTOP=system/desktop
    DOWNLOAD=downloads
    TEMPLATES=system/templates
    PUBLICSHARE=system/public
    DOCUMENTS=documents
    MUSIC=media/music
    PICTURES=media/photos
    VIDEOS=media/video
  '';
}
```

Closes https://github.com/NixOS/nixpkgs/issues/33282

### Elaboration

See https://github.com/NixOS/nixpkgs/issues/33282#issuecomment-524550842 for evolution

---
GitHub: https://github.com/NixOS/nixpkgs/pull/67389
base-commit: 83d179fc090f2d3c0bb7b26b614dceb05cb8b84a
