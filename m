From: "ivan" <ivan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: chromium-72.0.3626.121 is actually a vulnerable 72.0.3626.119
Date: Thu, 07 Mar 2019 00:08:56 +0000
Message-ID: <56998.c470328327@nixpkgs.nixlore.dev>
In-Reply-To: <56998@nixpkgs.nixlore.dev>
References: <56998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/56998#issuecomment-470328327
X-GitHub-Login: ivan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I checked `third_party/blink/renderer/core/fileapi/file_reader_loader.cc` in `/nix/store/ydy3zyb4hz5dh0j4gkmdfqjlk18ra8js-chromium-72.0.3626.121.tar.xz` and it is **not** patched with `Merge M72: FileReader: Make a copy of the ArrayBuffer when returning partial results.`, so we are vulnerable.
