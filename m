From: "obadz" <obadz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: xdg-XYZ --manual contains incorrect sed subsitution
Date: Mon, 16 May 2016 17:08:00 +0000
Message-ID: <13904.c219483233@nixpkgs.nixlore.dev>
In-Reply-To: <13904@nixpkgs.nixlore.dev>
References: <13904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/13904#issuecomment-219483233
X-GitHub-Login: obadz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There are still some problematic substitutions:

```
$ xdg-open --help
xdg-open - opens a /nix/store/dsq5q00ais2y9pfrn72zd2p6pyp3xk8a-file-5.25/bin/file or URL in the user's preferred application

Synopsis
xdg-open { /nix/store/dsq5q00ais2y9pfrn72zd2p6pyp3xk8a-file-5.25/bin/file | URL }
```

``` bash
        for /nix/store/qrwh7kib1wcq4ps7cbsr56jc5yw6bvj5-file-5.25/bin/file in "$dir"/applications/*.desktop "$dir"/applications/*/*.desktop "$dir"/applnk/*.desktop "$dir"/applnk/*/*.desktop; do
```

``` bash
    if [ ! -r "$1" ]; then
        exit_failure_file_permission_read "no permission to read /nix/store/qrwh7kib1wcq4ps7cbsr56jc5yw6bvj5-file-5.25/bin/file '$1'"
    fi
```

cc // @zimbatm
