From: "garbas" <garbas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] add nix-prefetch-source
Date: Sun, 08 Jan 2017 00:16:16 +0000
Message-ID: <21734.c271119767@nixpkgs.nixlore.dev>
In-Reply-To: <21734@nixpkgs.nixlore.dev>
References: <21734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21734#issuecomment-271119767
X-GitHub-Login: garbas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@timbertson i have updated an example from before a little bit (https://github.com/NixOS/nixpkgs/commit/45dcfb368cccc345ec4c1f7e7ddbabe9e047910e) if you ignore the details of ``fetchFromGitHubWithUpdate`` function (which needs some more work to be reusable) then the this would be the change needed in ``pkgs/tools/typesetting/pdf2odt/default.nix``.

from 

```nix
stdenv.mkDerivation rec {
  version = "2014-12-17";
  name = "pdf2odt-${version}";
  src = fetchFromGitHub {
    owner = "gutschke";
    repo = "pdf2odt";
    rev = "master";
    sha256 = "14f9r5f0g6jzanl54jv86ls0frvspka1p9c8dy3fnriqpm584j0r";
  };
  ...
}
```

to

```nix
stdenv.mkDerivation rec {
  version = "2014-12-17";
  name = "pdf2odt-${version}";
  src = fetchFromGitHubWithUpdate {
    owner = "gutschke";
    repo = "pdf2odt";
    branch = "master";
  };
  ...
}
```

Maybe we could actually make changes directly to ``fetchFromGithub``, to automatically gain *update* capabilities when ``branch`` and ``path`` argument is defined.
