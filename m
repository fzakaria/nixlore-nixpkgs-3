From: "cpages" <cpages@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Android NDK
Date: Wed, 20 Nov 2013 21:06:22 +0000
Message-ID: <1252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1252
X-GitHub-Login: cpages
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Building on top of @svanderburg's android work, I have since a while an expression for android's ndk. Until I find the time to polish it to a mergeable state, I thought at least I would let people know of its existence in my branch (https://github.com/cpages/nixpkgs/compare/master...android).

I use it together with an env in this form:

```
      droidEnv = myEnvFun {
          name = "droid";
          buildInputs = [ jdk ant androidsdk_4_1 androidndk which gnumake ];
          extraCmds = ''
            export ANDROID_HOME=${androidenv.androidsdk_4_1}/libexec/android-sdk-linux
            export PATH=\$PATH:${androidndk}
            export GNUMAKE=${gnumake}/bin/make
            export NDK_HOST_AWK=${gawk}/bin/gawk
          '';
      };
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/1252
