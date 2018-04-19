From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: rustc.x86_64-darwin broken on master
Date: Thu, 19 Apr 2018 23:42:29 +0000
Message-ID: <39177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39177
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not an expert on the Rust stuff, but wanted to alert everyone that it's broken currently. It looks like two failing network tests:

- net::tcp::tests::clone_accept_concurrent
- net::tcp::tests::close_read_wakes_up

https://hydra.nixos.org/job/nixpkgs/trunk/rustc.x86_64-darwin

/cc @Mic92 @LnL7

---
GitHub: https://github.com/NixOS/nixpkgs/issues/39177
