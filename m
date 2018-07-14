From: "angerman" <angerman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ghc: support musl-native!
Date: Sat, 14 Jul 2018 13:11:25 +0000
Message-ID: <43369.c405022889@nixpkgs.nixlore.dev>
In-Reply-To: <43369@nixpkgs.nixlore.dev>
References: <43369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43369#issuecomment-405022889
X-GitHub-Login: angerman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@nh2 first of this is pretty great!

I'm a bit confused about your symbol listings though. The first few lines of `
blank-me-up-symbols-pkgsMusl.txt` list:
```
abort
accept
accept4
_acquire_ptc
_aio_close
allocate
bytes_at_heapoverflow
allocateMightFail
allocatePinned
lock
lock
allocGroup
lock
allocGroupOnNode
lock
sync
sync
allocHashTable

allocLargeChunkOnNode
todo_block
tasks
anyUserHandlers
TextziApparziInput_car_closure
```

Maybe I don't understand `sort` right.

Also, your `pkgsMusl` managed to drop `Data.Aeson` completely from binary (according to the symbols). It would be quite interesting to see where that went and how we figured out we don't
need it.

Your stack builds I assume are non-muslc?  You might want to do a symbol comparison with those as well to see why `-split-sections` results in an increase of `9mb`. (That's almost 2/3rds more than the non `-split-sections` version!)
