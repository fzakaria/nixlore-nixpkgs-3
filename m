From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux bootstrap tools: Use same derivation whether cross compiling or not
Date: Tue, 27 Jun 2017 19:01:39 +0000
Message-ID: <26883.c311453771@nixpkgs.nixlore.dev>
In-Reply-To: <26883@nixpkgs.nixlore.dev>
References: <26883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26883#issuecomment-311453771
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For some reason it's trying to build a non-native `nukeReferences`, which doesn't sound right:
````
these derivations will be built:                                                                                   
  /nix/store/nyn46sb87pwi9cw5f50pfaz83i3dygwh-perl-5.24.1-aarch64-unknown-linux-gnu.drv
  /nix/store/0xl7hvyqlikl363dgys57qxmzhaxz9gx-nuke-references-aarch64-unknown-linux-gnu.drv
  /nix/store/57pnqsddsd9984kp85jaqw0w72zz6s4d-gcc-5.4.0-aarch64-unknown-linux-gnu.drv
...
````
