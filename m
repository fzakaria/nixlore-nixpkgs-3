From: "kirelagin" <kirelagin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: stack-1.6.3 needs unliftio-0.2.1.0
Date: Wed, 27 Dec 2017 01:58:37 +0000
Message-ID: <33097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/33097
X-GitHub-Login: kirelagin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The [build of stack-1.6.3](https://hydra.nixos.org/build/66599924) fails because of [this commit](https://github.com/commercialhaskell/stack/commit/b662e9b452c5f8f4a5f720b1d41c1c836d8a67fe). Many IO-related functions (`hSetBuffering` is one of them) now come from `UnliftIO.IO`, where they appeared in 0.2.1.0, instead of `System.IO`.

I am not sure whether upgrading `unliftio` or downgrading `stack` is a better solution, but it would definitely be nice to have working `stack`, one way or another 🤔. cc @peti

---
GitHub: https://github.com/NixOS/nixpkgs/issues/33097
