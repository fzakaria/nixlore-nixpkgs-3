From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Pulseaudio works incorrectly
Date: Mon, 24 Oct 2016 14:25:47 +0000
Message-ID: <19695.c255755478@nixpkgs.nixlore.dev>
In-Reply-To: <19695@nixpkgs.nixlore.dev>
References: <19695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19695#issuecomment-255755478
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jagajaga you could debug this using strace. Applications use unix sockets to connect to pulseaudio.

``` bash
$ strace -o /tmp/trace mpv ~/Musik/song.mp3
Ctrl-C

$ less /tmp/trace
...
connect(12, {sa_family=AF_UNIX, sun_path="/run/user/1000/pulse/native"}
...
```

1000 is your user id.
