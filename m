From: "bhipple" <bhipple@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ruamel: moved from bitbucket to sourceforge
Date: Tue, 18 Feb 2020 03:35:19 +0000
Message-ID: <80400.rc380440414@nixpkgs.nixlore.dev>
In-Reply-To: <80400.patch.7213dd9bbaf6@nixpkgs.nixlore.dev>
References: <80400@nixpkgs.nixlore.dev> <80400.patch.7213dd9bbaf6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80400#discussion_r380440414
X-GitHub-Login: bhipple
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ruamel_yaml_clib/default.nix b/pkgs/development/python-modules/ruamel_yaml_clib/default.nix
> @@ -10,9 +10,8 @@ buildPythonPackage rec {
> [...]
> -  src = fetchFromBitbucket {
> -    owner = "ruamel";
> -    repo = "yaml.clib";
> +  src = fetchhg {
> +    url = "http://hg.code.sf.net/p/ruamel-yaml-clib/code";
>      rev = version;
>      sha256 = "0kq6zi96qlm72lzj90fc2rfk6nm5kqhk6qxdl8wl9s3a42b0v6wl";
>    };

```
nix-build -A python3Packages.ruamel_yaml_clib.src --check
```
LGTM, at least on this front.  I'm surprised the hash didn't change between moving fetchers ...

BTW, even though the `src` input has the same directory hash, the reason this PR is a rebuild-the-world is that we have a dependency on the name of the directory for recursive hashes .... e.g., on master:

```
# On master
$ nix-build -A python3Packages.ruamel_yaml_clib.src
/nix/store/billhyciaqc7x2x3zhp0xyxld45pbpd8-source

$ nix-hash --type sha256 --base32 /nix/store/billhyciaqc7x2x3zhp0xyxld45pbpd8-source
0kq6zi96qlm72lzj90fc2rfk6nm5kqhk6qxdl8wl9s3a42b0v6wl


# On this PR:
$ nix-build -A python3Packages.ruamel_yaml_clib.src
/nix/store/h9k227wsfwd22bl7qwc8j724ajmxfnfs-hg-archive

$ nix-hash --type sha256 --base32 /nix/store/h9k227wsfwd22bl7qwc8j724ajmxfnfs-hg-archive
0kq6zi96qlm72lzj90fc2rfk6nm5kqhk6qxdl8wl9s3a42b0v6wl
```
Same hash . . . but the unpacked directory is named `hg-archive` instead of `source`, which gets exposed to the buidler via an env var, which causes the rebuild :(
