From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lumo: init at 1.8
Date: Sun, 08 Apr 2018 21:54:18 +0000
Message-ID: <38619.rc179962654@nixpkgs.nixlore.dev>
In-Reply-To: <38619.patch.e871c2905296@nixpkgs.nixlore.dev>
References: <38619@nixpkgs.nixlore.dev> <38619.patch.e871c2905296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38619#discussion_r179962654
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/clojure/lumo.nix b/pkgs/development/interpreters/clojure/lumo.nix
> @@ -0,0 +1,43 @@
> [...]
> +  buildPhase = ''
> +     # remove audible build notifications
> +     sed -i '/notify :audible true/d' build.boot
> +
> +     mkdir boot_home m2_home
> +
> +     BOOT_HOME=boot_home BOOT_LOCAL_REPO=m2_home \
> +       boot release

This requires network access which is not allowed in nix's sandbox build:
```
building '/nix/store/ll0w200d8lm0y0z3rn8hr27kbq43mh8d-lumo-1.8.0.drv'...
unpacking sources
unpacking source archive /nix/store/j5wh7z9jnzjx0dfa8g6ivsbyj6kfs276-source
source root is source
patching sources
configuring
no configure script, doing nothing
building
Downloading https://github.com/boot-clj/boot/releases/download/2.7.2/boot.jar...
Exception in thread "main" java.net.UnknownHostException: github.com
        at java.net.AbstractPlainSocketImpl.connect(AbstractPlainSocketImpl.java:184)
        at java.net.SocksSocketImpl.connect(SocksSocketImpl.java:392)
        at java.net.Socket.connect(Socket.java:589)
        at sun.security.ssl.SSLSocketImpl.connect(SSLSocketImpl.java:673)
        at sun.security.ssl.BaseSSLSocketImpl.connect(BaseSSLSocketImpl.java:173)
        at sun.net.NetworkClient.doConnect(NetworkClient.java:180)
        at sun.net.www.http.HttpClient.openServer(HttpClient.java:463)
        at sun.net.www.http.HttpClient.openServer(HttpClient.java:558)
        at sun.net.www.protocol.https.HttpsClient.<init>(HttpsClient.java:264)
        at sun.net.www.protocol.https.HttpsClient.New(HttpsClient.java:367)
        at sun.net.www.protocol.https.AbstractDelegateHttpsURLConnection.getNewHttpClient(AbstractDelegateHttpsURLConnection.java:191)
        at sun.net.www.protocol.http.HttpURLConnection.plainConnect0(HttpURLConnection.java:1156)
        at sun.net.www.protocol.http.HttpURLConnection.plainConnect(HttpURLConnection.java:1050)
        at sun.net.www.protocol.https.AbstractDelegateHttpsURLConnection.connect(AbstractDelegateHttpsURLConnection.java:177)
        at sun.net.www.protocol.http.HttpURLConnection.getInputStream0(HttpURLConnection.java:1564)
        at sun.net.www.protocol.http.HttpURLConnection.getInputStream(HttpURLConnection.java:1492)
        at sun.net.www.protocol.https.HttpsURLConnectionImpl.getInputStream(HttpsURLConnectionImpl.java:263)
        at java.net.URL.openStream(URL.java:1045)
        at Boot.download(Boot.java:176)
        at Boot.install(Boot.java:227)
        at Boot.main(Boot.java:241)
builder for '/nix/store/ll0w200d8lm0y0z3rn8hr27kbq43mh8d-lumo-1.8.0.drv' failed with exit code 1
error: build of '/nix/store/ll0w200d8lm0y0z3rn8hr27kbq43mh8d-lumo-1.8.0.drv' failed
```
Maybe it is possible to create a fixed-input derivation, that containts all the source code.
But I am not sure, how this would work for closure script.
