From: "LashaKamadadze" <LashaKamadadze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sable-desktop: init at 26.12.3
Date: Tue, 20 Oct 2026 13:54:27 +0000
Message-ID: <573087.rc4325775279@nixpkgs.nixlore.dev>
In-Reply-To: <573087.rc4323653580@nixpkgs.nixlore.dev>
References: <573087@nixpkgs.nixlore.dev> <573087.rc4323653580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573087#discussion_r4325775279
X-GitHub-Login: LashaKamadadze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261020135427.8LKBE70ggvktG7BJnRaBQLYwIkkix_Trf5NztXzOPN8@z>

> diff --git a/pkgs/by-name/sa/sable-desktop/package.nix b/pkgs/by-name/sa/sable-desktop/package.nix
> @@ -0,0 +1,250 @@
> [...]
> +    version = "152.0.6";
> +    gitRevision = "708dc14";
> +    chromiumVersion = "152.0.7977.83";
> +    srcHashes = {
> +      x86_64-linux = "sha256-2vjCtuY3h9apHWZiBaikUhQZk36rr0dyNzjIaupxNb0=";
> +      aarch64-linux = "sha256-aiRI7MzgGrJJUTH3VKHHWkkzOqFnipXLeU3+FmzEd9I=";
> +    };
> +  };

Thanks, makes sense. I dropped the pin: it now uses `cef-binary` from nixpkgs and removes the version check in cef-dll-sys's `build.rs`, the same way graphite does. `update.sh` is now just nix-update.

Tested against CEF 154.0.34 (`cef-binary` with #571896 applied): login, encrypted messages, voice messages and calls all work, with GPU acceleration.
