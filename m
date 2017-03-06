From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emem: 0.2.29 -> 0.2.30
Date: Mon, 06 Mar 2017 15:45:26 +0000
Message-ID: <23558.c284434742@nixpkgs.nixlore.dev>
In-Reply-To: <23558@nixpkgs.nixlore.dev>
References: <23558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23558#issuecomment-284434742
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When trying to convert `README.md` of `nixpkgs` I get the following error:
```
emem /etc/nixos/nixpkgs/README.md                 
Exception in thread "main" java.io.FileNotFoundException: /nix/store/sgyq67jncfnxz2pspvabcryhwqp2piya-emem-0.2.30/static/css/tomorrow.css (No such file or directory)
        at java.io.FileOutputStream.open0(Native Method)
        at java.io.FileOutputStream.open(FileOutputStream.java:270)
        at java.io.FileOutputStream.<init>(FileOutputStream.java:213)
        at java.io.FileOutputStream.<init>(FileOutputStream.java:162)
        at clojure.java.io$fn__9558.invokeStatic(io.clj:319)
        at clojure.java.io$fn__9558.invoke(io.clj:319)
        at clojure.lang.MultiFn.invoke(MultiFn.java:238)
        at clojure.java.io$copy.invokeStatic(io.clj:406)
        at clojure.java.io$copy.doInvoke(io.clj:391)
        at clojure.lang.RestFn.invoke(RestFn.java:425)
        at emem.util$copy_resources$f__905.invoke(util.clj:454)
        at emem.util$with_resources.invokeStatic(util.clj:404)
        at emem.util$with_resources.invoke(util.clj:398)
        at emem.util$copy_resources.invokeStatic(util.clj:455)
        at emem.util$copy_resources.doInvoke(util.clj:428)
        at clojure.lang.RestFn.invoke(RestFn.java:410)
        at emem.core$dump.invokeStatic(core.clj:230)
        at emem.core$dump.invoke(core.clj:207)
        at emem.core$_main.invokeStatic(core.clj:295)
        at emem.core$_main.doInvoke(core.clj:285)
        at clojure.lang.RestFn.applyTo(RestFn.java:137)
        at emem.core.main(Unknown Source)
```
Are the stylesheets missing here?
