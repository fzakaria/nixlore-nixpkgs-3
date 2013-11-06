From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Update SDL2 to v2.0.1
Date: Wed, 06 Nov 2013 14:11:38 +0000
Message-ID: <1171.c27875837@nixpkgs.nixlore.dev>
In-Reply-To: <1171@nixpkgs.nixlore.dev>
References: <1171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1171#issuecomment-27875837
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The expression should probably set

```
dontDisableStatic = true;
```

to enable the static libraries. This will keep the default builder from passing the `--disable-static` flag in the first place.
