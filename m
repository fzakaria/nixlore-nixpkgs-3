From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: option request: services.baloo.enable
Date: Fri, 24 Mar 2023 06:23:19 +0000
Message-ID: <63489.c1482312887@nixpkgs.nixlore.dev>
In-Reply-To: <63489@nixpkgs.nixlore.dev>
References: <63489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/63489#issuecomment-1482312887
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> i made a feature request

As mentioned in that feature request there is already a way to do this. Just FYI, flakes or no flakes plays no role in this and in the report `XDG_DATA_DIRS` is mentioned which is a mistake - it's supposed to be `XDG_CONFIG_DIRS`.

Upstream stated that kconfig (which baloo uses) respects `XDG_CONFIG_DIRS` which can be confirmed by running `strace balooctl status` and the file `/etc/xdg/baloofilerc` is indeed being opened and read.

So that means that for a user that does not _explicitly_ enable baloo in `$XDG_CONFIG_DIR/baloofilerc` _and_ with the following configuration, baloo will _not_ run:

```nix
{
  environment = {
    etc."xdg/baloofilerc".source = (pkgs.formats.ini {}).generate "baloorc" {
      "Basic Settings" = {
        "Indexing-Enabled" = false;
      };
    };
  };
}
```

``` sh
$ balooctl status
Baloo is currently disabled. To enable, please run balooctl enable
```

You don't technically need to create the file via `pkgs.formats.ini`, but it's much nicer than manually writing out ini files.
