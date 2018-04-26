From: "lukego" <lukego@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Accelerate nixpkgs loading?
Date: Thu, 26 Apr 2018 05:40:38 +0000
Message-ID: <39524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39524
X-GitHub-Login: lukego
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am often running multiple evaluations against the same `nixpkgs` version. Each time I run `nix-build` I have to wait while the same package definitions are evaluated. Is there a simple way to cache the evaluation of nixpkgs to speed up (decrease latency) of the builds?

I'm especially interested in building nix expressions in <100ms as part of an interactive graphical application ([Studio](https://github.com/studio/studio).) For example I have a visual inspector for a JIT compiler's data structures and the mouse-over tooltip automatically disassembles the machine code for an instruction. Currently I am calling the disassembler via shell but I would prefer to call it via `nix-build`. This is because I prefer to write my backend code in Nix and call it via a Nix API.

![screenshot 2018-04-25 21 29 02](https://user-images.githubusercontent.com/13791/39287616-e00b06ac-4924-11e8-83e9-32fe39c374d8.png)

I suppose that I could run a persistent `nix-repl` process and talk to that via pipes but I am hoping for something simpler. Like the way Emacs can serialize its heap to disk for quick restart later. Any tricks?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/39524
