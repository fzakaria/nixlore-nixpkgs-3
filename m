From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cc-wrapper: disable POSIX compatibility
Date: Tue, 17 Oct 2017 10:18:03 +0000
Message-ID: <30483.c337186403@nixpkgs.nixlore.dev>
In-Reply-To: <30483@nixpkgs.nixlore.dev>
References: <30483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30483#issuecomment-337186403
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@edolstra A random `configure` script that I encountered sets `POSIXLY_CORRECT` environment variable and then runs GCC. Turns out bash reacts to that variable and turns POSIX compatibility mode (think `sh` instead of `bash` -- no Bash extensions) by default, which breaks our script. This patch explicitly always disables this compatibility mode, just in case.

P.S. I have no idea what Bash developers were thinking when they allowed an environment variable to _change how a script is evaluated_ but oh well.
