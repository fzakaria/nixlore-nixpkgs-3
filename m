From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Visual Studio Code C# Extension cannot find Mono
Date: Sat, 08 Sep 2018 17:46:34 +0000
Message-ID: <44999.c419660704@nixpkgs.nixlore.dev>
In-Reply-To: <44999@nixpkgs.nixlore.dev>
References: <44999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/44999#issuecomment-419660704
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To clarify the problem is that it cannot execute the file `/home/bill/.vscode/extensions/ms-vscode.csharp-1.15.2/.omnisharp/1.30.1/bin/mono.linux-x86_64` because it's link-loader points to`/lib/ld-linux.so.2`. Patchelf can replace this with the correct link loader instead. It does not mean, that it cannot find the file.
