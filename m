From: "Lindenk" <Lindenk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Restarting containers is broken
Date: Tue, 23 Dec 2025 01:28:57 +0000
Message-ID: <43652.c3684726210@nixpkgs.nixlore.dev>
In-Reply-To: <43652@nixpkgs.nixlore.dev>
References: <43652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/43652#issuecomment-3684726210
X-GitHub-Login: Lindenk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just ran into this issue, although I'm not sure the steps to reproduce. I manually restarted the systemd service and it failed with this error

Update: I noticed this happens when a container has been entered with `nixos-container root-login` and the container has been restarted. The shell (zsh by default?) is suspended instead of terminated, which might be causing the issue
