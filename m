From: "pinage404" <pinage404@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Firefox missing Narrate feature
Date: Thu, 05 Jan 2023 21:42:18 +0000
Message-ID: <78880.c1372813015@nixpkgs.nixlore.dev>
In-Reply-To: <78880@nixpkgs.nixlore.dev>
References: <78880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/78880#issuecomment-1372813015
X-GitHub-Login: pinage404
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This works for me :

```sh
LD_LIBRARY_PATH=$(dirname $(dirname $(realpath $(which spd-say))))/lib firefox -p '' 'https://mdn.github.io/dom-examples/web-speech-api/speak-easy-synthesis/'
```

The page shows a select with the same voices that are listed with this command

```sh
spd-say -o pico -L
```

---

When i want text to speech, i have to stop Firefox, and restart it manually with the first command

---

I would like to permanently fix Firefox

```nix
{ pkgs
, ...
}:

{
  home.packages = [
    pkgs.speechd

    # some dark magic Nix stuff here
    (pkgs.firefox.override {
      # the equivalent to
      # LD_LIBRARY_PATH = "$(dirname $(dirname $(realpath $(which spd-say))))/lib";
    })
  ];
}
```

How to do that ?
