From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fetchFromGitHub inconsistent hash
Date: Mon, 30 Apr 2018 09:37:10 +0000
Message-ID: <39308.c385351939@nixpkgs.nixlore.dev>
In-Reply-To: <39308@nixpkgs.nixlore.dev>
References: <39308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39308#issuecomment-385351939
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

IIRC case conflicts are actually somewhat common, there are some in `ncurses` and both in Linux kernel sources and compiled modules. Besides, by the time Nix is inspecting the output it's too late to detect the problem (on a case-insensitive filesystem) as any colliding files have already overwritten each other.
