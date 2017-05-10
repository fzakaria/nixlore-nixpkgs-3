From: "rht" <rht@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Go compiler is built using clang, but buildGoPackage function then uses gcc, which can clash
Date: Wed, 10 May 2017 00:37:05 +0000
Message-ID: <25626.c300340241@nixpkgs.nixlore.dev>
In-Reply-To: <25626@nixpkgs.nixlore.dev>
References: <25626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25626#issuecomment-300340241
X-GitHub-Login: rht
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> So you see the error as well for issue14669.go, but are able to successfully run make in the go-ethereum repository?

Yes

Update: As stated, I was able to build from the earlier version, but when I pulled from the latest master, I found the same err:
```
# github.com/ethereum/go-ethereum/vendor/github.com/karalabe/hid
cgo-dwarf-inference:2:8: error: enumerator value for '__cgo_enum__0' is not an integer constant
cgo-dwarf-inference:10:8: error: enumerator value for '__cgo_enum__7' is not an integer constant
cgo-dwarf-inference:18:2: error: initializer element is not constant
cgo-dwarf-inference:18:2: note: (near initialization for '__cgodebug_data[0]')
cgo-dwarf-inference:25:2: error: initializer element is not constant
cgo-dwarf-inference:25:2: note: (near initialization for '__cgodebug_data[7]')
```
