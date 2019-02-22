From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] LanguageClient-neovim: 2018-09-07 -> 0.1.140
Date: Fri, 22 Feb 2019 10:20:37 +0000
Message-ID: <55857.c466348295@nixpkgs.nixlore.dev>
In-Reply-To: <55857@nixpkgs.nixlore.dev>
References: <55857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55857#issuecomment-466348295
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not sure why but running $ pkgs/misc/vim-plugins/update.py from channels/nixos-unstable (fa82ebccf66eef185d063d49a9e294a7a1e15d36), I get:
```

error: while evaluating the attribute 'src.rev' at /home/teto/nixpkgs2/pkgs/misc/vim-plugins/overrides.nix:63:5:
attribute 'rev' missing, at (string):8:13
Traceback (most recent call last):
  File "pkgs/misc/vim-plugins/update.py", line 353, in <module>
    main()
  File "pkgs/misc/vim-plugins/update.py", line 334, in main
    current_plugins = get_current_plugins()
  File "pkgs/misc/vim-plugins/update.py", line 144, in get_current_plugins
    out = subprocess.check_output(["nix", "eval", "--json", GET_PLUGINS])
  File "/nix/store/6la3fblc497pacyy0vxhnjq1l1wlb5w7-python3-3.7.2/lib/python3.7/subprocess.py", line 395, in check_output
    **kwargs).stdout
  File "/nix/store/6la3fblc497pacyy0vxhnjq1l1wlb5w7-python3-3.7.2/lib/python3.7/subprocess.py", line 487, in run
    output=stdout, stderr=stderr)
subprocess.CalledProcessError: Command '['nix', 'eval', '--json', '(with import <localpkgs> {};\nlet\n  hasChecksum = value: lib.isAttrs value && lib.hasAttrByPath ["src" "outputHash"] value;\n  getChecksum = name: value:\n    if hasChecksum value then {\n      submodules = value.src.fetchSubmodules or false;\n      sha256 = value.src.outputHash;\n      rev = value.src.rev;\n    } else null;\n  checksums = lib.mapAttrs getChecksum vimPlugins;\nin lib.filterAttrs (n: v: v != null) checksums)']' returned non-zero exit status 1
```
