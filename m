From: "emmanuelrosa" <emmanuelrosa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/transmission: allow prestart to create directories
Date: Tue, 04 Sep 2018 14:04:24 +0000
Message-ID: <42537.c418379230@nixpkgs.nixlore.dev>
In-Reply-To: <42537@nixpkgs.nixlore.dev>
References: <42537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42537#issuecomment-418379230
X-GitHub-Login: emmanuelrosa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

755/drwxr-xr-x is used because when the directories are created the absolute path is specified along with the "-p" option, causing `mkdir` to create any necessary parent directories. Those parent directories (/home, /var, etc) most likely would be 755. 770 is only used on the final directory in the path since that's the directory transmission should be writing to. Leaving the owner as root was probably an oversight on my part, so thank you for bringing it to my attention.
