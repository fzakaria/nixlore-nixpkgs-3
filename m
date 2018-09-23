From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gsconnect: init at 20
Date: Sun, 23 Sep 2018 00:03:54 +0000
Message-ID: <47059.c423781850@nixpkgs.nixlore.dev>
In-Reply-To: <47059@nixpkgs.nixlore.dev>
References: <47059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47059#issuecomment-423781850
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That is pretty weird:

```ShellSession
$ rg shared-library $(nix-build -A gnome3.folks)/share/gir-1.0/Folks-0.6.gir
$ rg shared-library $(nix-build -A atk.dev)/share/gir-1.0/Atk-1.0.gir
14:             shared-library="/nix/store/qhx7xr563xwlabxvb2azrllj5xdm3zyh-atk-2.28.1/lib/libatk-1.0.so.0"
```

Folks does not declare a library name in the GIR file.

cc @hedning
