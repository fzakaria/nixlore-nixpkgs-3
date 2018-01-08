From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Run check phase by default
Date: Mon, 08 Jan 2018 04:38:49 +0000
Message-ID: <33599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/33599
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not sure what other distributions do, but skipping check phases by default seems to me to be slightly unseemly to me. I rather be assuming upstream tests are valid/useful than not.

Also, this makes a better solution for #30437. We can make the default `doCheck ? hostPlatform == buildPlatform` so that one someone rights `doCheck = true;` they indeed test in all cases as requested, but when they leave out `doCheck` altogether, only native builds get their tests run. 

CC @grahamc @vcunat @globin @fpletz @dezgeg

---
GitHub: https://github.com/NixOS/nixpkgs/issues/33599
