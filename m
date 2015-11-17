From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gcc-4.9.3: Failed to link on AMD64
Date: Tue, 17 Nov 2015 22:59:06 +0000
Message-ID: <11104.c157537257@nixpkgs.nixlore.dev>
In-Reply-To: <11104@nixpkgs.nixlore.dev>
References: <11104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11104#issuecomment-157537257
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Most likely your system ran out of RAM or temp space during the build. Note that if `TMPDIR` is not set Nix uses `XDG_RUNTIME_DIR` which is on `tmpfs`.
