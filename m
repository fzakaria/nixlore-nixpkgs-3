From: "bhipple" <bhipple@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rust-cbindgen: 0.13.1 -> 0.13.2
Date: Sat, 04 Apr 2020 01:33:36 +0000
Message-ID: <83247.c608951226@nixpkgs.nixlore.dev>
In-Reply-To: <83247@nixpkgs.nixlore.dev>
References: <83247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83247#issuecomment-608951226
X-GitHub-Login: bhipple
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just built `firefox` on the last commit of `master` prior to the revert:

```console
$ git checkout 09dde57e93d010b786eed4796d53f34a6c6e3891^
$ nix-build -A firefox -A rust-cbindgen
/nix/store/4ipn59ydqk1xwy1l9adwkb0icz1ndhlb-firefox-74.0
/nix/store/q321xa7nd39jsgkpszpqlwdid6v56z45-rust-cbindgen-0.13.2
```
I suspect that the build is just huge and vulnerable to the build host running out of memory and the OS killing something, resulting in the appearance of failure.
