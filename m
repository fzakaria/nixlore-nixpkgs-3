From: "fubarbaz" <fubarbaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Dropbox crashes on first run
Date: Mon, 02 Jan 2017 18:29:43 +0000
Message-ID: <21148.c270005877@nixpkgs.nixlore.dev>
In-Reply-To: <21148@nixpkgs.nixlore.dev>
References: <21148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21148#issuecomment-270005877
X-GitHub-Login: fubarbaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ttuegel This is *not* in the dropbox-cli package, but in the daemon package. I believe it fails, because upstream just made a mistake. That is, `--help` is not implemented and crashing is how they "handle" it. You should be able to run it in strace and reproduce it now easily.
