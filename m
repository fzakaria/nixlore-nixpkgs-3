From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vlc: Add chromecast support; libmicrodns: Init at 0.0.10
Date: Sat, 30 Mar 2019 23:28:11 +0000
Message-ID: <58588.c478298238@nixpkgs.nixlore.dev>
In-Reply-To: <58588@nixpkgs.nixlore.dev>
References: <58588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58588#issuecomment-478298238
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~~@shazow you might want to add `protoc` to both `buildInputs` and `nativeBuildInputs`, see https://github.com/NixOS/nixpkgs/pull/53184#discussion_r244846577.~~

I looked around - `protoc` is used during build to generate cpp code and headers out of the `modules/stream_out/chromecast/cast_channel.proto`, but later on, is dynamically linked against `libprotobuf-lite.so.17` - which would need to be the one for whatever destination architecture this runs on.

protobuf seems to have a `--with-protoc=` configure option that allows to specify a native `protoc` binary when cross-compiling, and it looks like since https://github.com/NixOS/nixpkgs/pull/48450 we already make use of that.

So my guess would be that we only need `protobuf` in `buildInputs`, but I'd be glad to get some feedback from somebody a bit more familiar with that.

/cc @ryan4729, @dtzWill @Mic92.
