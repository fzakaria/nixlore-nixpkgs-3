From: "CMCDragonkai" <CMCDragonkai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dvc: init at 0.24.3
Date: Fri, 25 Jan 2019 01:02:25 +0000
Message-ID: <54530.c457417063@nixpkgs.nixlore.dev>
In-Reply-To: <54530@nixpkgs.nixlore.dev>
References: <54530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54530#issuecomment-457417063
X-GitHub-Login: CMCDragonkai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This might be the actual problem: https://github.com/iterative/dvc/issues/1509#issuecomment-457413812

Basically here https://github.com/iterative/dvc/blob/master/dvc/daemon.py#L69-L72

It tries to launch `dvc daemon` as  a subcommand through the Python executable. Like `"sys.executable" -m dvc`. Because it's not critical to the process, things still work, but we end up reporting that error.

Other than the change they are going to make to the source code, what would normally be the solution here on Nixpkgs? Should the package somehow set the `PYTHONHOME` as well so that `-m X` works as a subprocess fork+exec style? See the `_spawn_posix` in the same file.
