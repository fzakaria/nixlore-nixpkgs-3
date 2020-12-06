From: "taku0" <taku0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openjdk11: split gnome3 and gnome2 deps
Date: Sun, 06 Dec 2020 11:11:32 +0000
Message-ID: <73407.c739487628@nixpkgs.nixlore.dev>
In-Reply-To: <73407@nixpkgs.nixlore.dev>
References: <73407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73407#issuecomment-739487628
X-GitHub-Login: taku0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`glib` is required to read proxy settings from GSettings.

If `java.net.useSystemProxies` system property is`true`, GSettings is checked (and GConf is checked if GSettings is not available).

https://docs.oracle.com/en/java/javase/11/docs/api/java.base/java/net/doc-files/net-properties.html
https://github.com/openjdk/jdk11u/blob/master/src/java.base/unix/native/libnet/DefaultProxySelector.c
https://github.com/openjdk/jdk11u/blob/727ddb06fd780ecba80dd31db0700a0005ffedda/src/java.base/share/classes/sun/net/spi/DefaultProxySelector.java
