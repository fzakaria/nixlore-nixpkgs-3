From: "spacekitteh" <spacekitteh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: buildFHSUserEnv chroot, openjdk, statically-linked libraries in .so's, clang, and the procedure linkage table
Date: Tue, 03 Jan 2017 09:30:29 +0000
Message-ID: <21606.c270076345@nixpkgs.nixlore.dev>
In-Reply-To: <21606@nixpkgs.nixlore.dev>
References: <21606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21606#issuecomment-270076345
X-GitHub-Login: spacekitteh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Here](https://android.googlesource.com/platform/external/conscrypt/+/android-7.1.1_r6/Android.mk#341)'s where the BoringSSL library is (or at least, should be) statically linked into the libconscrypt_openjdk_jni.so file, which should then be used instead of openjdk loading openssl from the host.
