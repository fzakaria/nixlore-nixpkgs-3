From: "tomodachi94" <tomodachi94@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Trying to package Manager.io
Date: Mon, 13 May 2024 23:16:28 +0000
Message-ID: <30926.c2108970212@nixpkgs.nixlore.dev>
In-Reply-To: <30926@nixpkgs.nixlore.dev>
References: <30926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30926#issuecomment-2108970212
X-GitHub-Login: tomodachi94
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> How does one use `appimage-run` with additional libraries? I think I already know about `icu` above.

I'd approach this by extracting the AppImage (`./Manager-linux-x64.AppImage --appimage-extract`) and then using `autoPatchelfHook` on the resulting binaries.
