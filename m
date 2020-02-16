From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Support for the desktop protocol is missing in KIO after upgrading to plasma desktop 5.17.5
Date: Sun, 16 Feb 2020 23:22:03 +0000
Message-ID: <79707.c586767261@nixpkgs.nixlore.dev>
In-Reply-To: <79707@nixpkgs.nixlore.dev>
References: <79707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/79707#issuecomment-586767261
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have narrowed this down somewhat. Some background:

- `start_kdeinit` is a setuid binary that starts the Plasma session server; because it is setuid, its environment is reset at startup.
- `start_kdeinit_wrapper` reads the environment, runs `start_kdeinit`, and passes the environment through a pipe.
- `start_kdeinit` reads the environment from the pipe and sets the environment before calling `kdeinit5`.

I have verified that `start_kdeinit` truncates the environment, and I think that causes the problems we are seeing. I don't know why yet, but I have a suspect: `start_kdeinit` has some sanity checks for the environment that it reads (for security) and one of those checks is on the length of each individual environment entry. I suspect that the new `plasma-workspace` dependencies in Plasma 5.17 cause the limit to be exceeded.
