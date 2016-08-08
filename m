From: "YPares" <YPares@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Division of packages outputs
Date: Mon, 08 Aug 2016 13:33:41 +0000
Message-ID: <17593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17593
X-GitHub-Login: YPares
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

In order to know the path to some headers and libraries in packages which have 2 separated outputs (like .dev and .out), we had to resort to this technique: https://github.com/commercialhaskell/stack/issues/2435 because we don't know for each package whether it is split or not.

Is it a recommended pattern? Because this means that I have to parse the output of `lib.makeLibraryPath` or `lib.makeSearchPathOutput`, to get a list of directories, which looks a bit like an anti-pattern.
Is there a better way to do it? Should we add some functions to better support that pattern?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/17593
