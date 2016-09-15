From: "chris-martin" <chris-martin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Enable JNI for secp256k1
Date: Thu, 15 Sep 2016 20:44:22 +0000
Message-ID: <18638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18638
X-GitHub-Login: chris-martin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To create a package bitcoinj, `secp256k1` needs to be compiled with JNI enabled.

To do this, we need to set the `--enable-jni` configure flag, and we also need to have the `JAVA_HOME` environment variable to some JDK when we run `autogen.sh`.

I'm not sure what's the best way to do this, since a JDK is a heavyweight dependency and not all users of secp256k1 will need it. Should there be a parameter on the package somehow to enable JNI, or two derivations?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/18638
