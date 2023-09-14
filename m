From: "kjeremy" <kjeremy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `fetchgit` with `leaveDotGit = true` is still not completely deterministic
Date: Thu, 14 Sep 2023 20:23:27 +0000
Message-ID: <8567.c1720093115@nixpkgs.nixlore.dev>
In-Reply-To: <8567@nixpkgs.nixlore.dev>
References: <8567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8567#issuecomment-1720093115
X-GitHub-Login: kjeremy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Atemu Unfortunately there's a lot more going on. Many checks for `.git/` and its contents, https://github.com/PX4/PX4-Autopilot/blob/main/src/lib/version/px_update_git_header.py#L39 and a few others in the submodules.
