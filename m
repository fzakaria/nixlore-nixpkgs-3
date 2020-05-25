From: "lopsided98" <lopsided98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cycle detected in Darwin->Linux cross GCC
Date: Mon, 25 May 2020 17:25:09 +0000
Message-ID: <88213.c633660377@nixpkgs.nixlore.dev>
In-Reply-To: <88213@nixpkgs.nixlore.dev>
References: <88213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/88213#issuecomment-633660377
X-GitHub-Login: lopsided98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What I think is happening is that without e1831eb, the offending libraries stay in `$out`, so that doesn't create a dependency cycle. When they get moved to `$lib` they should get their RPATHs patched by the modified revert of d9feea5, but this doesn't happen because for some reason `patchelf` is not in `PATH`.
