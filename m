From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ffmpeg has two different implementations
Date: Sat, 01 May 2021 05:57:02 +0000
Message-ID: <15930.c830556775@nixpkgs.nixlore.dev>
In-Reply-To: <15930@nixpkgs.nixlore.dev>
References: <15930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15930#issuecomment-830556775
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, there is a pretty significant closure size:
```
[22:55:55] jon@nixos ~/projects/nixpkgs (master)
$ nix path-info -Sh ./small-bin
/nix/store/2d7sllqxhqcvdkfrdsa6g2sqzq0x1m0d-ffmpeg-4.3.2-bin	 254.9M
[22:56:24] jon@nixos ~/projects/nixpkgs (master)
$ nix path-info -Sh ./full
/nix/store/6sp1l5dr21dxv4x9xybxa6bw10kazdj4-ffmpeg-full-4.3.2	 536.3M
```
