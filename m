From: "Lindenk" <Lindenk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Restarting containers is broken
Date: Tue, 23 Dec 2025 15:04:33 +0000
Message-ID: <43652.c3686953221@nixpkgs.nixlore.dev>
In-Reply-To: <43652@nixpkgs.nixlore.dev>
References: <43652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/43652#issuecomment-3686953221
X-GitHub-Login: Lindenk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @Lindenk I came here looking for solutions to exactly the same scenario. Have you been able to fix it?

The only way I found to fix it was rebooting the entire server and letting nix figure itself out. As long as I don't have an open shell into the container while it's stopping it no longer seems to happen

I wonder, if a service running is a shell script in a container, that might cause the issue again. For whatever reason it seems to only suspend them which might be breaking the detection for whether or not it's down
