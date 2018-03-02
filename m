From: "shlevy" <shlevy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Add enableIfSupported helper
Date: Fri, 02 Mar 2018 16:15:56 +0000
Message-ID: <36226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/36226
X-GitHub-Login: shlevy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some packages don't make sense on some platforms, either because of core OS support (e.g. `libseccomp` on darwin) or because of missing support in the code. Other packages would like to depend on them, but only if they're supported. A helper like `enableIfSupported` that could be used like `buildInputs = [ (enableIfSupported libseccomp) ]` would be a nice way to generally express this pattern.

Action item from #35906

---
GitHub: https://github.com/NixOS/nixpkgs/issues/36226
