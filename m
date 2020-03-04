From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] home-assistant: 0.104.3 -> 0.106.5
Date: Wed, 04 Mar 2020 11:33:26 +0000
Message-ID: <81711.c594469754@nixpkgs.nixlore.dev>
In-Reply-To: <81711@nixpkgs.nixlore.dev>
References: <81711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81711#issuecomment-594469754
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

rebased on master, still fails:
```

[colemickens@aarch64:~/nixpkgs/pkgs/servers/home-assistant]$ export NIX_PATH=nixpkgs=/home/colemickens/nixpkgs

[colemickens@aarch64:~/nixpkgs/pkgs/servers/home-assistant]$ ./parse-requirements.py 
these derivations will be built:
  /nix/store/80h81mwy5rw0w99q910ap27d48x3i7qd-python3-3.7.6-env.drv
these paths will be fetched (0.05 MiB download, 0.28 MiB unpacked):
  /nix/store/8r8wsndr93l2xcvd0ry8qq58az9l17nv-bash-interactive-4.4-p23-dev
building '/nix/store/80h81mwy5rw0w99q910ap27d48x3i7qd-python3-3.7.6-env.drv'...
copying path '/nix/store/8r8wsndr93l2xcvd0ry8qq58az9l17nv-bash-interactive-4.4-p23-dev' from 'https://cache.nixos.org'...
created 257 symlinks in user environment
$ mypy --ignore-missing-imports ./parse-requirements.py
Success: no issues found in 1 source file
Generating component-packages.nix for version 0.106.5
Traceback (most recent call last):
  File "./parse-requirements.py", line 183, in <module>
    main()
  File "./parse-requirements.py", line 139, in main
    components = parse_components(version=version)
  File "./parse-requirements.py", line 65, in parse_components
    from script.hassfest.model import Integration
ModuleNotFoundError: No module named 'script'
```
I struggle with Python imports/modules/etc... and I don't see anything that has changed nearby to cause this.
