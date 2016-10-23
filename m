From: "basvandijk" <basvandijk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opencv-3.x: link to ippicv before configuring
Date: Sun, 23 Oct 2016 07:36:13 +0000
Message-ID: <19774.c255574107@nixpkgs.nixlore.dev>
In-Reply-To: <19774@nixpkgs.nixlore.dev>
References: <19774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19774#issuecomment-255574107
X-GitHub-Login: basvandijk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ippicv doesn't get downloaded using fetchurl. It gets downloaded by the opencv [makefile](https://github.com/opencv/opencv/blob/3.1.0/3rdparty/ippicv/downloader.cmake#L73) if it detects it hasn't been downloaded already.
