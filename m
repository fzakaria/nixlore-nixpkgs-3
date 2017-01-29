From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/78] Adding setcap-wrapper functionality to Nix
Date: Sun, 29 Jan 2017 17:43:00 +0000
Message-ID: <16654.c275931309@nixpkgs.nixlore.dev>
In-Reply-To: <16654@nixpkgs.nixlore.dev>
References: <16654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16654#issuecomment-275931309
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Re: binary cache: a _universal_ wrapper binary will be in the binary cache, dozens of per-binary wrappers will likely include one that is missing. So a local binary will be needed.

If you want to generate `*.real` entries with explicit package specification — that is understandable, but if you check that the binary is in `/var/setuid-wrappers/`, why not just always fetch `.real` from there? You could even check `.real` to have 'u=sr,og=r' mode (non-root writes are supposed to unset setuid bit); if someone can put bad contents into a setuid file on non-noexec FS, the wrapper is not needed.
