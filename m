From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: fetchGitPrivate: fatal: No path specified
Date: Wed, 30 May 2018 05:38:39 +0000
Message-ID: <41245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/41245
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

I am trying to use fetchgitPrivate on a gitolite repo. nix-build returns `No path specified. See 'man git-pull' for valid url syntax"`; here is the source I use:
```
    src = super.fetchgitPrivate {
      url = "git://gitolite@IPV4:mptcp.git";  # I obfuscated the real IP 192.168.X.X with IPV4
      rev = "de77de05db08c6a76fe6dcea69c63a3ec563ee6f";
      sha256 = "9999999999999999999999999999999999999999999999999999999999999999";
    };
```

I added to NIX_PATH ssh-config-file=HOME/.ssh/config which has right 600.


```
These derivations will be built:
  /nix/store/2dcwb5lnw9k8f2l32042wwdvnf431zji-mptcp-de77de0.drv
  /nix/store/hz27g899yqf9qv4226dabv3dna2xhcf1-linux-config-4.9.60-mptcp_v0.93.drv
  /nix/store/z4hw6289fnpl66gzhvl4jswg50k28ci7-linux-4.9.60-mptcp_v0.93.drv
building '/nix/store/2dcwb5lnw9k8f2l32042wwdvnf431zji-mptcp-de77de0.drv'...
exporting git://gitolite@IPV4:mptcp.git (rev de77de05db08c6a76fe6dcea69c63a3ec563ee6f) into /nix/store/0xqk46fmb2hnl7biwc7gvclsbwpmmbsr-mptcp-de77de0
Initialized empty Git repository in /nix/store/0xqk46fmb2hnl7biwc7gvclsbwpmmbsr-mptcp-de77de0/.git/
fatal: No path specified. See 'man git-pull' for valid url syntax
fatal: No path specified. See 'man git-pull' for valid url syntax
Unable to checkout de77de05db08c6a76fe6dcea69c63a3ec563ee6f from git://gitolite@IPV4:mptcp.git.
note: keeping build directory '/tmp/nix-build-mptcp-de77de0.drv-6'
builder for '/nix/store/2dcwb5lnw9k8f2l32042wwdvnf431zji-mptcp-de77de0.drv' failed with exit code 1
cannot build derivation '/nix/store/z4hw6289fnpl66gzhvl4jswg50k28ci7-linux-4.9.60-mptcp_v0.93.drv': 1 dependencies couldn't be built
error: build of '/nix/store/z4hw6289fnpl66gzhvl4jswg50k28ci7-linux-4.9.60-mptcp_v0.93.drv' failed
```



## Technical details

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the
results.
 - system: `"x86_64-linux"`
 - host os: `Linux 4.16.11, NixOS, 18.09.git.a257bd2 (Jellyfish)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.0.2`
 - nixpkgs: `/home/teto/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/41245
