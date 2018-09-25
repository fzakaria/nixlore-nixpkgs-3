From: "jabarszcz" <jabarszcz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] autojump: rework
Date: Tue, 25 Sep 2018 21:40:39 +0000
Message-ID: <40725.c424511109@nixpkgs.nixlore.dev>
In-Reply-To: <40725@nixpkgs.nixlore.dev>
References: <40725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40725#issuecomment-424511109
X-GitHub-Login: jabarszcz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nixos beginner here.
From what I understand, bash completions are lazily loaded (since [this commit](https://github.com/NixOS/nixpkgs/pull/32534/commits/9988224c2a1632ae9ee9ab0ba19b79e014d4f681)) and thus `autojump.bash` is no longer sourced by default. I added `programs.bash.interactiveShellInit = "source /run/current-system/sw/share/autojump/autojump.bash";` to my configuration and it seems to work, although I am not sure that it is the best way to do this.
