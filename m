From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] [Demo] splice.nix: poor man's implementation of Gentoo-like use-flags
Date: Wed, 20 Feb 2019 21:58:40 +0000
Message-ID: <56109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56109
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

# What? Why?

See #56110.

# `git log`

- splice.nix: poor man's implementation of Gentoo-like use-flags

  Now, instantiate `mpv`, add

  ```
  poorMansUseFlags = {
    pulseaudioSupport = false;
  };
  ```

  (Sure, there is `pulseaudio` option already, I wanted to propose to set `x11Support`, but setting it breaks evaluation ATM...)

  Instantiate `mpv` again. Compare drvs.

# `nix-instantiate` environment

- Host OS: Linux 4.9, SLNOS 19.03
- Nix: nix-env (Nix) 2.1.3
- Multi-user: yes
- Sandbox: yes
- NIXPKGS_CONFIG:

```nix
{
  checkMeta = true;
  doCheckByDefault = true;
}
```

# `nix-env -qaP` diffs

- On x86_64-linux: noop
- On aarch64-linux: noop
- On x86_64-darwin: noop

---
GitHub: https://github.com/NixOS/nixpkgs/pull/56109
base-commit: 2a81eceeba6d9b0499c0a9dc569921765321cdd0
