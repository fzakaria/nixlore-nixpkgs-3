From: "AlexeyRaga" <AlexeyRaga@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: fetchFromGitHub fails when the repo starts with "dot"
Date: Fri, 14 Feb 2020 11:13:59 +0000
Message-ID: <80109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/80109
X-GitHub-Login: AlexeyRaga
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
fetchFromGitHub fails when the repo starts with "dot". 
The error is:

```
trying https://github.com/gpakosz/.tmux/archive/f4fc2730cf1a2ae26ebf3707548945a73cd74ff1.tar.gz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100   155    0   155    0     0    210      0 --:--:-- --:--:-- --:--:--   210
100 20032    0 20032    0     0  14318      0 --:--:--  0:00:01 --:--:-- 14318
unpacking source archive /private/tmp/nix-build-source.drv-0/f4fc2730cf1a2ae26ebf3707548945a73cd74ff1.tar.gz
error: zip file must contain a single file or directory.
```

The file _does_ contain a single directory, in this case `.tmux-f4fc2730cf1a2ae26ebf3707548945a73cd74ff1`. 

**To Reproduce**
Steps to reproduce the behavior:

Use the following expression:
```
let
  oh-my-tmux = pkgs.fetchFromGitHub {
    owner = "gpakosz";
    repo = ".tmux";
    rev = "f4fc2730cf1a2ae26ebf3707548945a73cd74ff1";
    # sha256 = "1zg9k8yk1iw01vl8m44w4sv20lln4l0lq9dafc09lxmgxm9dllj4";
  };
in
  {
      programs.tmux = {
      tmuxConfig = builtins.readFile "${oh-my-tmux.outPath}/.tmux.conf";
  }
```

**Expected behavior**
I expect the repository to be downloaded and the files in it to be accessible even when the directory or the files start with "dot".

**Metadata**
```
$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-darwin"`
 - host os: `Darwin 18.2.0, macOS 10.14.1`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.2.2`
 - channels(araga): `"darwin"`
 - channels(root): `"darwin, nixpkgs-19.09pre184174.b5478fd1a2e"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/80109
