From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] trilium: fix missing GSettings schemas
Date: Fri, 08 Feb 2019 20:24:23 +0000
Message-ID: <55449.r201770617@nixpkgs.nixlore.dev>
In-Reply-To: <55449@nixpkgs.nixlore.dev>
References: <55449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55449#pullrequestreview-201770617
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

We have `wrapGAppsHook` for this.

To use it simply:
1. add it as a `nativeBuildInputs`
2. add `gtk3` and the like to `buildInputs` so they're in the env

Though since we're already wrapping in `preFixup` it will result in two wrappers.
So what you can do to eliminate that is:
```nix
preFixup = ''
  gappsWrapperArgs+=(--prefix LD_LIBRARY_PATH : ${atomEnv.libPath})
'';
```
