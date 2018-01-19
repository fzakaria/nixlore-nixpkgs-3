From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: su does not retain `XDG_RUNTIME_DIR`
Date: Fri, 19 Jan 2018 16:38:00 +0000
Message-ID: <34042.c359020332@nixpkgs.nixlore.dev>
In-Reply-To: <34042@nixpkgs.nixlore.dev>
References: <34042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34042#issuecomment-359020332
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It would be useful if you could share why are you trying to run the program in `su`.

`su` does not really initialize session so it is not suitable for any desktop applications. You can use `machinectl shell --uid=anotheruser` if you want to create session for another user (see https://unix.stackexchange.com/a/348008/41260).
