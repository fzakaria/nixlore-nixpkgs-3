From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python.pkgs: msgpack changes and neovim update
Date: Sat, 10 Feb 2018 12:01:37 +0000
Message-ID: <34809.c364646807@nixpkgs.nixlore.dev>
In-Reply-To: <34809@nixpkgs.nixlore.dev>
References: <34809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34809#issuecomment-364646807
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Why is that postPatch thing necessary? Shouldn't changing the pname result in the other tarball being downloaded and everything is fine for msgpack-python?

If you want to download also the tarball, one would have to write `src = oldAttrs.override {inherit pname; sha256 = "..."};`. In this case, there is no need for it because the only change is this constant which we can easily modify ourselves.
