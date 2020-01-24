From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] manta: init 1.6.0
Date: Fri, 24 Jan 2020 03:34:58 +0000
Message-ID: <75755.c577978077@nixpkgs.nixlore.dev>
In-Reply-To: <75755@nixpkgs.nixlore.dev>
References: <75755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75755#issuecomment-577978077
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

would you need python at runtime? if so, we need to wrap the executable

```
        wrapProgram $out/bin/manta \
        --prefix PATH : "${python2}/bin"
```
the package needed is `nativeBuildInputs = [ makeWrapper ]; `
