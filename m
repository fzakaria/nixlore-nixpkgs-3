From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] readline8,bash5: init
Date: Tue, 08 Jan 2019 06:34:25 +0000
Message-ID: <53628.c452190873@nixpkgs.nixlore.dev>
In-Reply-To: <53628@nixpkgs.nixlore.dev>
References: <53628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53628#issuecomment-452190873
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Statically linked bash 5 using musl: `/nix/store/9wfgiygqnzzfz6fpd5jsbr8fifawr3d3-bash-5.0-p0` which you can grab via the ALLVM cachix FWIW!  See https://allvm.cachix.org for setup, then point `nix-store -r` or other commands at the path.

Built without explicitly disabling bash malloc, which might be a problem but thought I'd see how vanilla bash worked :).  And recent musl's support for malloc interposition/replacement means there's reason for it to maybe work.  Anyway, enjoy!

EDIT: bash5Interactive (with readline): `/nix/store/7c9gl3601khn3mdkkb4nq77ws2rsz7jd-bash-interactive-5.0-p0/bin/bash` :heart:
