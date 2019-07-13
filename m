From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pympress: init at 1.2.0
Date: Sat, 13 Jul 2019 03:16:21 +0000
Message-ID: <62137.c511083223@nixpkgs.nixlore.dev>
In-Reply-To: <62137@nixpkgs.nixlore.dev>
References: <62137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62137#issuecomment-511083223
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just ran the following commands on NixOS unstable with sandboxing enabled:

```ShellSession
$ git hub pull checkout 62137
Fetching pull/62137/head from git@github.com:NixOS/nixpkgs.git
$ nix-build -A pympress
/nix/store/wxhipgsg3qg0fajad28zv9rji76s7jb9-pympress-1.2.0
$ result/bin/pympress ~/Documents/video.pdf
[00007fb2f0006990] cache_read stream error: cannot pre fill buffer
[00007fb2f8001310] cache_read stream error: cannot pre fill buffer
[00007fb2f80189c0] mjpeg demux error: cannot peek
[00007fb2f00212e0] mjpeg demux error: cannot peek
[000000000192d270] main input error: Your input can't be opened
[000000000192d270] main input error: VLC is unable to open the MRL 'file:///home/jtojnar/Documents/bayesian_opt.mp4'. Check the log for details.
[00000000019234c0] main input error: Your input can't be opened
[00000000019234c0] main input error: VLC is unable to open the MRL 'file:///home/jtojnar/Documents/bayesian_opt.mp4'. Check the log for details.

```

I do see the player but clicking play does not seem to do anything:

![Screenshot from 2019-07-13 05-13-01](https://user-images.githubusercontent.com/705123/61166395-fd666100-a52c-11e9-8553-d2e85ab6b4c7.png)
