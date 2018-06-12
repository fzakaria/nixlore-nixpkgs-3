From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix aliases.nix using the wrong self refs.
Date: Tue, 12 Jun 2018 20:17:43 +0000
Message-ID: <41810.c396719495@nixpkgs.nixlore.dev>
In-Reply-To: <41810@nixpkgs.nixlore.dev>
References: <41810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41810#issuecomment-396719495
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The fact revealed by this PR that `xz` is from `bootstrap-stage4-stdenv-linux` on Linux is unexpected. (On Darwin it is from `stdenv-darwin` as expected.) You can test this with:
```
$ nix-instantiate --eval -A mc.builder -A mc.stdenv.name -A xz.builder -A xz.stdenv.name
# expected
"/nix/store/qckzjk3406va7h6s40cy9s75z2w715rq-bash-4.4-p19/bin/bash"
"stdenv-linux"
# unexpected
"/nix/store/d1prcspbh2qsviipvnaxizcj8l3g7fpw-bootstrap-tools/bin/bash"
"bootstrap-stage4-stdenv-linux"
```
@Ericson2314, could you look into this?
