From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] java-service-wrapper: init at 3.5.41
Date: Fri, 29 Nov 2019 23:16:55 +0000
Message-ID: <67824.rc352255185@nixpkgs.nixlore.dev>
In-Reply-To: <67824.r324866790@nixpkgs.nixlore.dev>
References: <67824@nixpkgs.nixlore.dev> <67824.r324866790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67824#discussion_r352255185
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/java-service-wrapper/default.nix b/pkgs/misc/java-service-wrapper/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +    cp bin/wrapper $out/bin/wrapper
> +    cp lib/wrapper.jar $out/lib/wrapper.jar
> +    cp lib/libwrapper.so $out/lib/libwrapper.so
> +  '';
> +
> +  meta = with stdenv.lib; {
> +    description = "Enables a Java Application to be run as a Windows Service or Unix Daemon";
> +    homepage = "https://wrapper.tanukisoftware.org/";

```suggestion
    homepage = "https://wrapper.tanukisoftware.com/";
```
otherwise one get a certificate error
