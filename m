From: "sachin-sankar" <sachin-sankar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] limusic: init at 1.5.0
Date: Thu, 24 Dec 2026 11:39:32 +0000
Message-ID: <602861.rc5045755948@nixpkgs.nixlore.dev>
In-Reply-To: <602861.rc4936911547@nixpkgs.nixlore.dev>
References: <602861@nixpkgs.nixlore.dev> <602861.rc4936911547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602861#discussion_r5045755948
X-GitHub-Login: sachin-sankar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/limusic/package.nix b/pkgs/by-name/li/limusic/package.nix

No, this is an environment variable, not a crate. RUSTY_V8_ARCHIVE is the v8 crate's documented way to supply its prebuilt librusty_v8 static library offline, instead of letting build.rs download it from the rusty_v8 GitHub releases. nixpkgs' deno package does the same. sourceProvenance includes binaryNativeCode to reflect that this prebuilt library is used.
