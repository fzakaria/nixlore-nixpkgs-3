From: "berker-z" <berker-z@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] marcel-rs: init at 0-unstable-2027-01-02
Date: Sat, 02 Jan 2027 17:00:56 +0000
Message-ID: <610679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610679
X-GitHub-Login: berker-z
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20270102170056.Tj2awufQPaBwdl2_Q6Zgjcjf1b65X0fY5ELnzr2P_Xg@z>

Marcel is a file manager written in Rust that I've been using as my daily driver for the past few months. Its filesystem operations are heavily inspired by Yazi, another open source project I deeply respect, and it uses GPUI for its graphical interface. I'd like to make it available to other NixOS users, including its desktop integration. The PR adds pkgs.marcel-rs and a NixOS module with separate, opt-in options for opening folders, Show in Folder and file chooser integration.
The package builds against stock nixpkgs on x86_64-linux and passes all 490 tests. I've also tested the application, Show in Folder and the file chooser backend on Wayland. The aarch64-linux package evaluates successfully but hasn't been built or tested. Marcel itself has undergone several rounds of LLM-assisted code reviews focusing on file safety, in addition to, as mentioned, months of daily use. I used Codex to help prepare and test the packaging and module changes.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/610679
base-commit: be143dc25bc9d0642197550fe89aedf1c4d4badd
