From: "pbogdan" <pbogdan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos.tests.keymap.*: increase timeouts
Date: Sat, 25 Nov 2017 19:56:04 +0000
Message-ID: <32020.c346962372@nixpkgs.nixlore.dev>
In-Reply-To: <32020@nixpkgs.nixlore.dev>
References: <32020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32020#issuecomment-346962372
X-GitHub-Login: pbogdan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Based on debugging code @aszlig wrote in https://github.com/aszlig/nixpkgs/commit/596bdaa4e6a515583b7003697ea5f891ccbeafa4:

![failure](https://user-images.githubusercontent.com/157610/33234095-ace7cf72-d218-11e7-9713-9f7787605651.png)

Looks like perhaps wrong `xterm` window is in focus? Based on the hash `bhrwaz91305gwa..` window is the one running the `test-input-reader` script (I may be misunderstanding how the test is supposed to work).
