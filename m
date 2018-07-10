From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zoom-us: set qt plugin paths in wrapper
Date: Tue, 10 Jul 2018 10:19:14 +0000
Message-ID: <43149.c403774072@nixpkgs.nixlore.dev>
In-Reply-To: <43149@nixpkgs.nixlore.dev>
References: <43149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43149#issuecomment-403774072
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, :0.

I have now no ideas why GUI isn't shown. However I've tried to inject `autoPatchelfHook` into previous expression and got same result - no GUI. So,
a) either patching ELFs make bad things
b) or absence of following libraries (I had to remove those because I don't know which packages are expected to provide necessary libraries) makes bad things: 
```
    $packagePath/platforms/libqeglfs.so
    $packagePath/platformthemes/libqgtk3.so
    $packagePath/egldeviceintegrations/*.so
    $packagePath/QtQuick/*/*.so
```
