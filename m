From: "edef1c" <edef1c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Replace /usr/bin/env with env-friendly
Date: Tue, 19 Jan 2016 13:08:21 +0000
Message-ID: <12474.c172847534@nixpkgs.nixlore.dev>
In-Reply-To: <12474@nixpkgs.nixlore.dev>
References: <12474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12474#issuecomment-172847534
X-GitHub-Login: edef1c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I understand that for normal NixOS systems, this will increase the size of the closure (by 21 kilobytes), but limiting the impurity of `/usr/bin/env` by ensuring it is only used for the one thing that requires it seems worth 21K to me. For my containers, glibc isn't even necessarily present, so it does affect closure size.
