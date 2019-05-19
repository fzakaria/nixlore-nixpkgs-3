From: "d3rped" <d3rped@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] krita: fixed missing python path
Date: Sun, 19 May 2019 12:28:26 +0000
Message-ID: <61653.rc285378082@nixpkgs.nixlore.dev>
In-Reply-To: <61653.rc285370065@nixpkgs.nixlore.dev>
References: <61653@nixpkgs.nixlore.dev> <61653.rc285370065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61653#discussion_r285378082
X-GitHub-Login: d3rped
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/krita/default.nix b/pkgs/applications/graphics/krita/default.nix
> @@ -44,6 +44,15 @@ mkDerivation rec {
>      "-DCMAKE_BUILD_TYPE=RelWithDebInfo"
>    ];
>  
> +  postInstall = ''
> +    mkdir -p $out/${python3Packages.python.sitePackages}
> +    ln -s ${python3Packages.pyqt5}/${python3Packages.python.sitePackages}/PyQt5/ $out/${python3Packages.python.sitePackages}/PyQt5
> +    export PYTHONPATH=$PYTHONPATH:$out/${python3Packages.python.sitePackages}

I was under the impression that the pythonpath would not contain PyQt. 
After taking a look at the resulting startup script it turns out I'm wrong. 
The (sorted and formatted) pythonpath list looks like that:
```
/nix/store/6w864g2fjwx8x8vvbw8mp33z4r9n54qi-python3.7-sip-4.19.13/lib/python3.7/site-packages
/nix/store/6w864g2fjwx8x8vvbw8mp33z4r9n54qi-python3.7-sip-4.19.13/lib/python3.7/site-packages
/nix/store/6w864g2fjwx8x8vvbw8mp33z4r9n54qi-python3.7-sip-4.19.13/lib/python3.7/site-packages
/nix/store/6w864g2fjwx8x8vvbw8mp33z4r9n54qi-python3.7-sip-4.19.13/lib/python3.7/site-packages
/nix/store/6w864g2fjwx8x8vvbw8mp33z4r9n54qi-python3.7-sip-4.19.13/lib/python3.7/site-packages
/nix/store/6w864g2fjwx8x8vvbw8mp33z4r9n54qi-python3.7-sip-4.19.13/lib/python3.7/site-packages
/nix/store/6w864g2fjwx8x8vvbw8mp33z4r9n54qi-python3.7-sip-4.19.13/lib/python3.7/site-packages
/nix/store/6w864g2fjwx8x8vvbw8mp33z4r9n54qi-python3.7-sip-4.19.13/lib/python3.7/site-packages
/nix/store/86w4n5knvwpfc4h1i1gn984hwrxxjj5n-python3.7-PyQt-5.11.3/lib/python3.7/site-packages
/nix/store/86w4n5knvwpfc4h1i1gn984hwrxxjj5n-python3.7-PyQt-5.11.3/lib/python3.7/site-packages
/nix/store/86w4n5knvwpfc4h1i1gn984hwrxxjj5n-python3.7-PyQt-5.11.3/lib/python3.7/site-packages
/nix/store/86w4n5knvwpfc4h1i1gn984hwrxxjj5n-python3.7-PyQt-5.11.3/lib/python3.7/site-packages
/nix/store/86w4n5knvwpfc4h1i1gn984hwrxxjj5n-python3.7-PyQt-5.11.3/lib/python3.7/site-packages
/nix/store/86w4n5knvwpfc4h1i1gn984hwrxxjj5n-python3.7-PyQt-5.11.3/lib/python3.7/site-packages
/nix/store/86w4n5knvwpfc4h1i1gn984hwrxxjj5n-python3.7-PyQt-5.11.3/lib/python3.7/site-packages
/nix/store/86w4n5knvwpfc4h1i1gn984hwrxxjj5n-python3.7-PyQt-5.11.3/lib/python3.7/site-packages
/nix/store/j560xfxnbfnb6z5fks1gjyv987qv2kip-krita-4.1.8/lib/python3.7/site-packages
/nix/store/s3xn5ig3ygqsrpl9ycgm4jw4a89naj0j-python3.7-dbus-python-1.2.4/lib/python3.7/site-packages
/nix/store/s3xn5ig3ygqsrpl9ycgm4jw4a89naj0j-python3.7-dbus-python-1.2.4/lib/python3.7/site-packages
/nix/store/s3xn5ig3ygqsrpl9ycgm4jw4a89naj0j-python3.7-dbus-python-1.2.4/lib/python3.7/site-packages
/nix/store/s3xn5ig3ygqsrpl9ycgm4jw4a89naj0j-python3.7-dbus-python-1.2.4/lib/python3.7/site-packages
/nix/store/s3xn5ig3ygqsrpl9ycgm4jw4a89naj0j-python3.7-dbus-python-1.2.4/lib/python3.7/site-packages
/nix/store/s3xn5ig3ygqsrpl9ycgm4jw4a89naj0j-python3.7-dbus-python-1.2.4/lib/python3.7/site-packages
/nix/store/s3xn5ig3ygqsrpl9ycgm4jw4a89naj0j-python3.7-dbus-python-1.2.4/lib/python3.7/site-packages
/nix/store/s3xn5ig3ygqsrpl9ycgm4jw4a89naj0j-python3.7-dbus-python-1.2.4/lib/python3.7/site-packages
/nix/store/s5f3vpmig33nk4zyk228q55wdydd3pc2-python3-3.7.3/lib/python3.7/site-packages
/nix/store/s5f3vpmig33nk4zyk228q55wdydd3pc2-python3-3.7.3/lib/python3.7/site-packages
/nix/store/s5f3vpmig33nk4zyk228q55wdydd3pc2-python3-3.7.3/lib/python3.7/site-packages
/nix/store/s5f3vpmig33nk4zyk228q55wdydd3pc2-python3-3.7.3/lib/python3.7/site-packages
/nix/store/s5f3vpmig33nk4zyk228q55wdydd3pc2-python3-3.7.3/lib/python3.7/site-packages
/nix/store/s5f3vpmig33nk4zyk228q55wdydd3pc2-python3-3.7.3/lib/python3.7/site-packages
/nix/store/s5f3vpmig33nk4zyk228q55wdydd3pc2-python3-3.7.3/lib/python3.7/site-packages
/nix/store/s5f3vpmig33nk4zyk228q55wdydd3pc2-python3-3.7.3/lib/python3.7/site-packages
/nix/store/yf4i32dx953p2dv2agfdyxdwg6ba0l61-python3.7-setuptools-41.0.1/lib/python3.7/site-packages
/nix/store/yf4i32dx953p2dv2agfdyxdwg6ba0l61-python3.7-setuptools-41.0.1/lib/python3.7/site-packages
/nix/store/yf4i32dx953p2dv2agfdyxdwg6ba0l61-python3.7-setuptools-41.0.1/lib/python3.7/site-packages
/nix/store/yf4i32dx953p2dv2agfdyxdwg6ba0l61-python3.7-setuptools-41.0.1/lib/python3.7/site-packages
/nix/store/yf4i32dx953p2dv2agfdyxdwg6ba0l61-python3.7-setuptools-41.0.1/lib/python3.7/site-packages
/nix/store/yf4i32dx953p2dv2agfdyxdwg6ba0l61-python3.7-setuptools-41.0.1/lib/python3.7/site-packages
/nix/store/yf4i32dx953p2dv2agfdyxdwg6ba0l61-python3.7-setuptools-41.0.1/lib/python3.7/site-packages
/nix/store/yf4i32dx953p2dv2agfdyxdwg6ba0l61-python3.7-setuptools-41.0.1/lib/python3.7/site-packages
```

There is a similar issue in the pyqt5 Package, it's pythonpath looks like that.
```
/nix/store/86w4n5knvwpfc4h1i1gn984hwrxxjj5n-python3.7-PyQt-5.11.3/lib/python3.7/site-packages
/nix/store/imvzjph1rfizpq3acb7yp9lgjc68hk4d-python3.7-PyQt5.sip-4.19.13/lib/python3.7/site-packages
/nix/store/imvzjph1rfizpq3acb7yp9lgjc68hk4d-python3.7-PyQt5.sip-4.19.13/lib/python3.7/site-packages
/nix/store/imvzjph1rfizpq3acb7yp9lgjc68hk4d-python3.7-PyQt5.sip-4.19.13/lib/python3.7/site-packages
/nix/store/s3xn5ig3ygqsrpl9ycgm4jw4a89naj0j-python3.7-dbus-python-1.2.4/lib/python3.7/site-packages
/nix/store/s5f3vpmig33nk4zyk228q55wdydd3pc2-python3-3.7.3/lib/python3.7/site-packages
/nix/store/s5f3vpmig33nk4zyk228q55wdydd3pc2-python3-3.7.3/lib/python3.7/site-packages
/nix/store/s5f3vpmig33nk4zyk228q55wdydd3pc2-python3-3.7.3/lib/python3.7/site-packages
/nix/store/s5f3vpmig33nk4zyk228q55wdydd3pc2-python3-3.7.3/lib/python3.7/site-packages
/nix/store/s5f3vpmig33nk4zyk228q55wdydd3pc2-python3-3.7.3/lib/python3.7/site-packages
/nix/store/yf4i32dx953p2dv2agfdyxdwg6ba0l61-python3.7-setuptools-41.0.1/lib/python3.7/site-packages
/nix/store/yf4i32dx953p2dv2agfdyxdwg6ba0l61-python3.7-setuptools-41.0.1/lib/python3.7/site-packages
/nix/store/yf4i32dx953p2dv2agfdyxdwg6ba0l61-python3.7-setuptools-41.0.1/lib/python3.7/site-packages
```

We should probably also be concerned about the fact that the nativeBuildInputs and other build time dependencies end up in there.
I've removed the above mentioned lines and am rebuilding it right now (that will take a few  hours though).
