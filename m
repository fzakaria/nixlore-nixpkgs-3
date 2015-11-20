From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Composable docker images with Nix
Date: Fri, 20 Nov 2015 21:37:04 +0000
Message-ID: <11156.c158531238@nixpkgs.nixlore.dev>
In-Reply-To: <11156@nixpkgs.nixlore.dev>
References: <11156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11156#issuecomment-158531238
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@trishume and the advantages:
1. No need to worry about the "context"
2. No need to chain `RUN && && && &&` to the death, we do only one layer per build.
3. It takes care of making an actual diff with the base image.
4. As usual nix, you don't need to sort out dependencies manually.
5. No need to mess with your system docker.
6. Smaller, even smaller when packages will have proper multi outputs.
