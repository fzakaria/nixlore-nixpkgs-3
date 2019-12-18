From: "mmilata" <mmilata@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libreoffice: merge -still and -fresh into common expression
Date: Wed, 18 Dec 2019 12:27:06 +0000
Message-ID: <75850.c567011300@nixpkgs.nixlore.dev>
In-Reply-To: <75850@nixpkgs.nixlore.dev>
References: <75850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75850#issuecomment-567011300
X-GitHub-Login: mmilata
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Still does have `unopkg`:
```
/nix/store/sbh2wv63c3hqqwc6qh47m9gcqp2wj19j-libreoffice-6.2.6.2/lib/libreoffice/program/unopkg
```

Looks like for 6.1 we used to create the symlink but lost it for 6.2: 2bc8c6705eceb0b4098b0d86ab7cbafc369426d7

I made a small change to the PR where all arguments to the `default.nix` are passed to `override.nix` to make it more flexible.
