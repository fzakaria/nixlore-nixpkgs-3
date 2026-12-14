From: "Kupac" <Kupac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] trimmomatic: 0.40 -> 0.42
Date: Mon, 14 Dec 2026 20:54:16 +0000
Message-ID: <602234.c7713572106@nixpkgs.nixlore.dev>
In-Reply-To: <602234@nixpkgs.nixlore.dev>
References: <602234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602234#issuecomment-7713572106
X-GitHub-Login: Kupac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Have you tried building it  on Darwin? I can't check it with github actions, because darwin runners are timing out. But last time it failed with a test. If that's the case, it could be solved by adding `doCheck = ! stdenv.hostPlatform.isDarwin;` or something similar. It would be OK to skip the test, as it's checked on Linux builds. Do you have a way to test this?
