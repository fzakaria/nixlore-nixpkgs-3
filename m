From: "eadwu" <eadwu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glava: init at v1.4.5
Date: Sat, 07 Jul 2018 18:44:43 +0000
Message-ID: <42103.c403235618@nixpkgs.nixlore.dev>
In-Reply-To: <42103@nixpkgs.nixlore.dev>
References: <42103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42103#issuecomment-403235618
X-GitHub-Login: eadwu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently I have the following, though I can't seem to expand `$out`
```nix
  writeScript "glava" ''
    #!${stdenv.shell}
    case "$1" in
      --copy-config)
        cp -r $out/etc/xdg/glava ~/.config/glava
        ;;
      *)
        $out/usr/bin/glava $@
    esac
  ''
```
