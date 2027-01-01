From: "hughobrien" <hughobrien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: llama-cpp, whisper-cpp: bundled GGML libraries collide in buildEnv
Date: Fri, 01 Jan 2027 07:04:14 +0000
Message-ID: <554440.c8275520205@nixpkgs.nixlore.dev>
In-Reply-To: <554440@nixpkgs.nixlore.dev>
References: <554440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/554440#issuecomment-8275520205
X-GitHub-Login: hughobrien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this was resolved with #571274 (`c75ae60efc`, `whisper-cpp: 1.9.2 -> 1.9.5`), which is in both `nixos-26.11` and `nixos-unstable`.

It now builds with `WHISPER_USE_SYSTEM_LLAMA=ON` (dragging in `WHISPER_USE_SYSTEM_GGML=ON`) against `llama-cpp`, so it no longer sucks in and installs`libggml*` libraries.

Verified at `9e4891880d23` 

Closing.
