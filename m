From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vim: add config option to generate global vimrc
Date: Mon, 02 Jun 2014 13:10:36 +0000
Message-ID: <959.c44834700@nixpkgs.nixlore.dev>
In-Reply-To: <959@nixpkgs.nixlore.dev>
References: <959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/959#issuecomment-44834700
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Then IMHO the wrapper should be moved out of all-packages.nix (so it doesn't show up in nix-env) and into a NixOS module.

Also, you can just do

```
environment.etc.vimrc.text = "bla bla";
```

to generate /etc/vimrc.
