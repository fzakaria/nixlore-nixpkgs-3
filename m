From: "markus2342" <markus2342@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mariadb galera: init at 25.3.23
Date: Tue, 27 Mar 2018 13:19:34 +0000
Message-ID: <33176.c376521832@nixpkgs.nixlore.dev>
In-Reply-To: <33176@nixpkgs.nixlore.dev>
References: <33176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33176#issuecomment-376521832
X-GitHub-Login: markus2342
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The PR didn't build for us without the asio library. See https://github.com/mayflower/nixpkgs/commit/f3a391b3fd45f4ce070bce35ec397e2e52f5cd11 for more.

Additionally we had problems with using galera when state transfers should be happening. It might not be relevant for this PR but we had to include several runtime dependencies for making the transfer scripts work. Unfortunately, the process still gets stuck on the receiving side of the state transfer when using mysqldump. We haven't found a solution for that yet.
