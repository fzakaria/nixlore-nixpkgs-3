From: "Radvendii" <Radvendii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] win-dll-link: Fix to look for DLLs in lib/
Date: Thu, 25 Jun 2020 11:02:25 +0000
Message-ID: <38632.c649469947@nixpkgs.nixlore.dev>
In-Reply-To: <38632@nixpkgs.nixlore.dev>
References: <38632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38632#issuecomment-649469947
X-GitHub-Login: Radvendii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm seeing that `libstdc++-6.dll` is in a strange place: it's in the folder `x86_64-w64-mingw32/lib` folder of its derivation, which is neither linked to via `-L` nor is it in the `$PATH` variable. (the regular `bin` folder of that derivation is in `$PATH`).
