From: "Anton-Latukha" <Anton-Latukha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: services.emacs.{enable, install} do not work
Date: Mon, 23 Sep 2019 18:50:38 +0000
Message-ID: <69287.c534233826@nixpkgs.nixlore.dev>
In-Reply-To: <69287@nixpkgs.nixlore.dev>
References: <69287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/69287#issuecomment-534233826
X-GitHub-Login: Anton-Latukha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also in commit what was deleted in `emacs`, was
```nix
      GTK_DATA_PREFIX = "${config.system.path}";
    } // (if cfg.defaultEditor then {
        EDITOR = mkOverride 900 "${editorScript}/bin/emacseditor";
      } else {}
```

I did not have that `cfg.defaultEditor` systemwide or in user (`EDITOR == nano`(facepalm shame)).

So that `if` results in `{}`.
