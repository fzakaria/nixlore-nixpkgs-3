From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd: system units picked up from user path and user units picked up from system path
Date: Fri, 03 May 2019 10:57:15 +0000
Message-ID: <59473.c489058621@nixpkgs.nixlore.dev>
In-Reply-To: <59473@nixpkgs.nixlore.dev>
References: <59473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/59473#issuecomment-489058621
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After further inspection, this file seems purely informational and is actually not consulted anywhere in the rest of the systemd source code I think...  The patch that introduced the change _does_ do the ordering correctly in the systemd source code (The C Files).  but still doesn't hurt to flip them around =)
