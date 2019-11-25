From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] make-iso9660-image: produce stable GPT disk GUID
Date: Mon, 25 Nov 2019 22:13:08 +0000
Message-ID: <74174.c558363695@nixpkgs.nixlore.dev>
In-Reply-To: <74174@nixpkgs.nixlore.dev>
References: <74174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74174#issuecomment-558363695
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I guess the main thing to consider/test here is whether dropping  `--uefi` from the `isohybrid` invocation is safe. It *seems* safe from my tests, but looking at the image with `cfdisk` it changed quite a lot (it is now 1 big partition instead of 2 separate ones). I'd love input on this!
