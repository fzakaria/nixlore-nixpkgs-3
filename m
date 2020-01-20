From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pdfpc: Fix gstreamer video playback issue #73321
Date: Mon, 20 Jan 2020 22:57:56 +0000
Message-ID: <78125.c576454312@nixpkgs.nixlore.dev>
In-Reply-To: <78125@nixpkgs.nixlore.dev>
References: <78125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78125#issuecomment-576454312
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For some reason this didn't work for me. I do:
```
nixpkgs-review pr 78125 
wget https://github.com/pdfpc/pdfpc/releases/download/v4.3.0/pdfpc-video-example.zip
nix run nixpkgs.unzip -c unzip pdfpc-video-example.zip
cd pdfpc-video-example/
pdfpc -wS video-example.pdf
```
and it freezes the viewer. If I do it without "-wS", it just flips to the next page when I click.
