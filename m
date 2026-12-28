From: "abkein" <abkein@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.gradio: disable some more flaky tests
Date: Mon, 28 Dec 2026 05:53:55 +0000
Message-ID: <608304.c8140798149@nixpkgs.nixlore.dev>
In-Reply-To: <608304@nixpkgs.nixlore.dev>
References: <608304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608304#issuecomment-8140798149
X-GitHub-Login: abkein
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The actual upstream regression is FFmpeg c31a781412 (https://github.com/FFmpeg/FFmpeg/commit/c31a781412a3aa801cc0997ba001177f258f4d80). It splits the MP3 encoder delay across packets, but the muxer records only the first part.

Upstream already fixed it in b0b86104 (https://github.com/FFmpeg/FFmpeg/commit/b0b86104e1cfa2fd6c186027cea67e1dfb65f10b).

Could you please fix that actual cause instead? I.e. `fetchpatch2` to ffmpeg, instead of disabling tests.
