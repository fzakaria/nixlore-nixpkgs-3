From: "eraserhd" <eraserhd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: graalvm8: fails on darwin with "Error compiling query code"
Date: Mon, 30 Mar 2020 12:28:27 +0000
Message-ID: <83772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/83772
X-GitHub-Login: eraserhd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

Both a local package of mine and clj-kondo cannot build with graalvm8.  The error is the same, but it occurs in a different file.  I'm on `master`, but this has been happening ever since graalvm8 19.2.1 was merged (granted, this was an improvement over the prior situation).

**To Reproduce**

```
$ nix-build . -A clj-kondo
```

**Expected behavior**
Build success.

**Screenshots**
```
...
[clj-kondo:36294]        (cap):     394.32 ms
[clj-kondo:36294]        setup:     631.32 ms
Error: Error compiling query code (in /var/folders/pq/k0s7p0bx7lz9nn1sk5h3nzymty834y/T/SVM-7092200027434014152/JNIHeaderDirectives.c). Compiler command  /nix/store/0963sa2x7jqjnshcdhs07i7swssf3vsq-gcc-8.4.0/bin/gcc -F /nix/store/2vk4q26phv6j0596vyq8h02j9h8qg026-apple-framework-CoreFoundation/Library/Frameworks -framework CoreFoundation -I/System/Volumes/Data/nix/store/8p22m2wa50kpbc5xji2qcjiwklcr60q2-graal-19.2.1/include/darwin /var/folders/pq/k0s7p0bx7lz9nn1sk5h3nzymty834y/T/SVM-7092200027434014152/JNIHeaderDirectives.c -o /var/folders/pq/k0s7p0bx7lz9nn1sk5h3nzymty834y/T/SVM-7092200027434014152/JNIHeaderDirectives output included error: collect2: error: ld returned 1 exit status
com.oracle.svm.core.util.UserError$UserException: Error compiling query code (in /var/folders/pq/k0s7p0bx7lz9nn1sk5h3nzymty834y/T/SVM-7092200027434014152/JNIHeaderDirectives.c). Compiler command  /nix/store/0963sa2x7jqjnshcdhs07i7swssf3vsq-gcc-8.4.0/bin/gcc -F /nix/store/2vk4q26phv6j0596vyq8h02j9h8qg026-apple-framework-CoreFoundation/Library/Frameworks -framework CoreFoundation -I/System/Volumes/Data/nix/store/8p22m2wa50kpbc5xji2qcjiwklcr60q2-graal-19.2.1/include/darwin /var/folders/pq/k0s7p0bx7lz9nn1sk5h3nzymty834y/T/SVM-7092200027434014152/JNIHeaderDirectives.c -o /var/folders/pq/k0s7p0bx7lz9nn1sk5h3nzymty834y/T/SVM-7092200027434014152/JNIHeaderDirectives output included error: collect2: error: ld returned 1 exit status
        at com.oracle.svm.core.util.UserError.abort(UserError.java:114)
        at com.oracle.svm.hosted.c.NativeLibraries.reportErrors(NativeLibraries.java:196)
        at com.oracle.svm.hosted.NativeImageGenerator.processNativeLibraryImports(NativeImageGenerator.java:1524)
        at com.oracle.svm.hosted.NativeImageGenerator.setupNativeLibraries(NativeImageGenerator.java:1005)
        at com.oracle.svm.hosted.NativeImageGenerator.setupNativeImage(NativeImageGenerator.java:834)
        at com.oracle.svm.hosted.NativeImageGenerator.doRun(NativeImageGenerator.java:524)
        at com.oracle.svm.hosted.NativeImageGenerator.lambda$run$0(NativeImageGenerator.java:444)
        at java.util.concurrent.ForkJoinTask$AdaptedRunnableAction.exec(ForkJoinTask.java:1386)
        at java.util.concurrent.ForkJoinTask.doExec(ForkJoinTask.java:289)
        at java.util.concurrent.ForkJoinPool$WorkQueue.runTask(ForkJoinPool.java:1056)
        at java.util.concurrent.ForkJoinPool.runWorker(ForkJoinPool.java:1692)
        at java.util.concurrent.ForkJoinWorkerThread.run(ForkJoinWorkerThread.java:157)
Error: Image build request failed with exit status 1
com.oracle.svm.driver.NativeImage$NativeImageError: Image build request failed with exit status 1
        at com.oracle.svm.driver.NativeImage.showError(NativeImage.java:1447)
        at com.oracle.svm.driver.NativeImage.build(NativeImage.java:1225)
        at com.oracle.svm.driver.NativeImage.performBuild(NativeImage.java:1187)
        at com.oracle.svm.driver.NativeImage.main(NativeImage.java:1146)
builder for '/nix/store/3nxa1r92vaq9kpqywnfi5licnfznfkzx-clj-kondo-2019.12.14.drv' failed with exit code 1
error: build of '/nix/store/3nxa1r92vaq9kpqywnfi5licnfznfkzx-clj-kondo-2019.12.14.drv' failed
```


**Metadata**

 - system: `"x86_64-darwin"`
 - host os: `Darwin 19.2.0, macOS 10.15.2`
 - multi-user?: `no`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.2.2`
 - channels(jfelice): `"darwin, nixpkgs-19.09pre184803.d567c486ca5"`
 - nixpkgs: `/Users/jfelice/src/dotfiles/nixpkgs`


Maintainer information:
```yaml
attribute:
- clj-kondo
- graalvm8
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/83772
