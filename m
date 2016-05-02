From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nvim: Failed to load python host after latest unstable release
Date: Mon, 02 May 2016 13:09:13 +0000
Message-ID: <15161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15161
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

When starting `nvim`:
```

function <SNR>50_InitializePythonBuiltin[23]..provider#python#Call[9]..remote#host#Require[13]..provider#pythonx#Require, Zeile 15
Vim(if):Channel was closed by the client
Failed to load python host. You can try to see what happened by starting Neovim with the environment variable $NVIM_PYTHON_LOG_FILE set to a file and opening the generated log file. Also, the host stderr will be available in Neovim log, so it may contain useful information. See also ~/.nvimlog.
```
The log gives me:
```
2016-05-02 14:53:46,608 [ERROR @ session.py:run:117] 24168 - Setup error: No module named script_host
```
### Steps to reproduce

Install neovim on the latest unstable.
### Technical details
- System: 16.09.git.37b4261 (Flounder)
- Nix version: nix-env (Nix) 1.11.2
- Nixpkgs version: "16.09pre82105.7465bcd"
### More information

I also tried to rebuild neovim on 7465bcd67a2177c63adeec66398b1b581260b31e with 6768d3be9c48fc908da2f53cd1d60cd0ce1cad06 reverted (because the update of the package broke things for me) and `pythonPackages.neovim: 0.0.38 -> 0.1.0`. The commit which I tried to build and run neovim from can be found [here](https://github.com/matthiasbeyer/nixpkgs/tree/own-nixos-unstable) (I also tried from the [latest unstable release](7465bcd67a2177c63adeec66398b1b581260b31e))

---
GitHub: https://github.com/NixOS/nixpkgs/issues/15161
