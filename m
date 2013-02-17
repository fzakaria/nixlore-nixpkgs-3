From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] Add IntelliJ IDEA CE version 11.
Date: Sun, 17 Feb 2013 09:10:02 +0000
Message-ID: <89.c13683003@nixpkgs.nixlore.dev>
In-Reply-To: <89@nixpkgs.nixlore.dev>
References: <89@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89#issuecomment-13683003
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would keep this request. I takes commits by the branch name, so you can change it completely.

BTW, I tried to fix the problems in the expression and also update it to 12.0.3 https://github.com/vcunat/nixpkgs/compare/vlada;idea Feel free to build on it. It compiles fine, but on running I get the exceptions below. I haven't looked into it since.

`
$ ./result/bin/idea.sh
Java HotSpot(TM) 64-Bit Server VM (build 20.7-b02, mixed mode)
Exception in thread "main" java.lang.NoClassDefFoundError: java/lang/ReflectiveOperationException
        at java.lang.Class.forName0(Native Method)
        at java.lang.Class.forName(Class.java:247)
        at com.intellij.ide.Bootstrap.main(Bootstrap.java:40)
        at com.intellij.ide.Bootstrap.main(Bootstrap.java:34)
        at com.intellij.idea.Main.main(Main.java:81)
Caused by: java.lang.ClassNotFoundException: java.lang.ReflectiveOperationException
        at com.intellij.util.lang.UrlClassLoader.findClass(UrlClassLoader.java:79)
        at java.lang.ClassLoader.loadClass(ClassLoader.java:306)
        at com.intellij.util.lang.UrlClassLoader.loadClass(UrlClassLoader.java:92)
        at java.lang.ClassLoader.loadClass(ClassLoader.java:247)
        ... 5 more
`
