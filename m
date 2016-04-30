From: "Mathnerd314" <Mathnerd314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: remove redundant services.dovecot2.package option
Date: Sat, 30 Apr 2016 06:48:35 +0000
Message-ID: <14898.c215942501@nixpkgs.nixlore.dev>
In-Reply-To: <14898@nixpkgs.nixlore.dev>
References: <14898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14898#issuecomment-215942501
X-GitHub-Login: Mathnerd314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Why should the dovecot service act differently and not be consistent with other NixOS services that provide such functionality?

As I mentioned, the majority of NixOS services use direct pkgs references (pkgs.my-pkg). So consistency would suggest removing `.package`. For some (database) packages @edolstra [introduced](https://github.com/NixOS/nixpkgs/commit/a446fa9099ff120efd08e6d7f7abc2d3c0c51590) a `.package` option, because automatically picking a version might cause upgrade issues, but now that's fixed with either [versioning the dataDir](https://github.com/NixOS/nixpkgs/commit/52fc0872963b52811e6ef7f54518b15c2d87b8dc) or [using system.stateVersion](https://github.com/NixOS/nixpkgs/commit/ace332eb36fd537c9a2674d591fd5e723f8fcb62) (neither of which need a `.package` option). But for dovecot it is definitely (?) not needed; it only got added because @peti was unsure about it, and now he has decided against it.

I guess you could argue based on cargo-cult programming, but that is a strawman too. I have opened #15098 to remove the postgresql option, you can comment there if you think it's still useful.
