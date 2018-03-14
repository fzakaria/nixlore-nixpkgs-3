From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] arangodb: 3.3.3 -> 3.3.4
Date: Wed, 14 Mar 2018 07:30:56 +0000
Message-ID: <36958.c372929027@nixpkgs.nixlore.dev>
In-Reply-To: <36958@nixpkgs.nixlore.dev>
References: <36958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36958#issuecomment-372929027
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36958&attempt_id=3f6d8d65-89f7-4e6f-9e27-498ce4064971)

Attempted: arangodb

Partial log (click to expand)
```
../../../../3rdParty/V8/v5.7.492.77/./src/objects.h:3513:55: warning: invalid use of incomplete type 'class v8::internal::Heap'
       return Shape::SeededHashForObject(key, GetHeap()->HashSeed(), object);
                                                       ^~
In file included from ../../../../3rdParty/V8/v5.7.492.77/./src/runtime/runtime-utils.h:9:0,
                 from ../../../../3rdParty/V8/v5.7.492.77/src/runtime/runtime-error.cc:5:
../../../../3rdParty/V8/v5.7.492.77/./src/globals.h:441:7: note: forward declaration of 'class v8::internal::Heap'
 class Heap;
       ^~~~
building of '/nix/store/rrqgsdrsma7xsf9vxb96zpvwrdx3ky6l-arangodb-3.3.4.drv' timed out after 3600 seconds
error: build of '/nix/store/rrqgsdrsma7xsf9vxb96zpvwrdx3ky6l-arangodb-3.3.4.drv' failed
```
