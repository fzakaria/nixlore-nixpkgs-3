From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: environment.sessionVariables conflict prevents nixos-rebuild
Date: Sun, 06 Nov 2016 19:01:27 +0000
Message-ID: <20225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20225
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

On latest master (aa094fe084ea03146db30117a8a029269463bb86):

```
$ sudo nixos-rebuild boot -I nixpkgs=.
building Nix...
building the system configuration...
error: The unique option `environment.sessionVariables.LD_LIBRARY_PATH' is defined multiple times, in `/home/bfo/proj/code/forks/nixpkgs2/nixos/modules/services/hardware/sane.nix' and `/home/bfo/proj/code/forks/nixpkgs2/nixos/modules/hardware/opengl.nix'.
[fatal error]
```

Both definitions look something like ```environment.sessionVariables.LD_LIBRARY_PATH = [ "foo" ]```.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/20225
