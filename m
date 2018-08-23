From: "tadfisher" <tadfisher@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Steam's "Steam Play" feature does not work on NixOS
Date: Thu, 23 Aug 2018 02:13:15 +0000
Message-ID: <45492.c415258738@nixpkgs.nixlore.dev>
In-Reply-To: <45492@nixpkgs.nixlore.dev>
References: <45492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/45492#issuecomment-415258738
X-GitHub-Login: tadfisher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Steam uses `buildFHSUserEnv` which internally creates a user namespace. This namespace will be limited to your user namespace's ulimit, so ultimately the fix is either to raise the ulimit globally in systemd or configure a separate user with a higher ulimit and run steam as that user.
