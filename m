From: "uri-canva" <uri-canva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: JNI with jdk10 on macOS delegates to system installed jdk
Date: Thu, 11 Oct 2018 06:40:55 +0000
Message-ID: <48197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/48197
X-GitHub-Login: uri-canva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

When creating a JVM via JNI using the `jdk10` nix derivation, the resulting code delegates the creation of the jvm to the system jdk.

### Steps to reproduce

Assuming you have jdk10 installed in a profile, and a working version of clang++ (clang installed from Nix into a profile requires some wrappers / extra flags to work):
```
$ clang -I/nix/var/nix/profiles/per-user/user/jdk10-profile/include -L/nix/var/nix/profiles/per-user/user/jdk10-profile/jre/lib/server -ljvm -Wl,-rpath,/nix/var/nix/profiles/per-user/user/jdk10-profile/jre/lib/server java.cpp
$ ./a.out
No Java runtime present, requesting install.
$ echo $?
97
```
`java.cpp`:
```
#include <jni.h>

int main(int argc, char* argv[])
{
  JavaVMInitArgs args;
  args.version = JNI_VERSION_1_8;
  args.ignoreUnrecognized = false;

  JNIEnv* env;
  JavaVM* jvmTemp;
  JNI_CreateJavaVM(&jvmTemp, (void **)env, &args);

  return jvmTemp->DestroyJavaVM();
}
```
https://user-images.githubusercontent.com/33242106/46785176-b3253900-cd7c-11e8-8be9-fbb87d5baa4c.png

## Technical details

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the
results.
```
 - system: `"x86_64-darwin"`
 - host os: `Darwin 18.0.0, macOS 10.14`
 - multi-user?: `no`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.1.1`
 - channels(uri): `"nixpkgs-19.03pre152822.f1737fa6466"`
 - nixpkgs: `/Users/uri/.nix-defexpr/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/48197
