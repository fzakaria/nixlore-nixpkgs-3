From: "vanceism7" <vanceism7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] flutter: init 1.12.13+hotfix.8
Date: Tue, 28 Jan 2020 00:48:07 +0000
Message-ID: <76420.c579027116@nixpkgs.nixlore.dev>
In-Reply-To: <76420@nixpkgs.nixlore.dev>
References: <76420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76420#issuecomment-579027116
X-GitHub-Login: vanceism7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ```nix
> import nixpkgs {
>   config = {
>     android_sdk.accept_license = true;
>   };
> }
> ```
I think this is the best solution if you're trying to create a build environment. I plugged it into my shell.nix like so and everything fired off without a hitch
```
with import <nixpkgs> {  
  config = {  
    android_sdk.accept_license = true;  
  }; 
}; 
 
let  
  flutter = (import (builtins.fetchTarball 
    "https://github.com/babariviere/nixpkgs/archive/flutter-init.tar.gz") {}).flutter; # this will be replaced when merged into NixOS 
 
in  
pkgs.mkShell { 
  buildInputs = [  
    flutter  
  ]; 
 
  ANDROID_HOME = "${pkgs.androidsdk_9_0}/libexec/android-sdk";
}
```
Thanks everyone for all your hard work on this!
