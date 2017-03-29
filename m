From: "maurer" <maurer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] OCaml Package Updates
Date: Wed, 29 Mar 2017 22:00:50 +0000
Message-ID: <24393.c290239831@nixpkgs.nixlore.dev>
In-Reply-To: <24393@nixpkgs.nixlore.dev>
References: <24393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24393#issuecomment-290239831
X-GitHub-Login: maurer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That just leaves `ctypes` that I have a personal care about - `async_ssl` and `functoria` fixes were to get nox-review wip to report all changes clean. `async_ssl` because it needs to be bumped to use the new `ctypes` (which forces it onto `ppx` infrastructure as well), and `functoria` because it never actually built without `4.03` due to a missing API, so I just masked it off with an if.
