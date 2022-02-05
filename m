From: "loafofpiecrust" <loafofpiecrust@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Starting postgresql demands that `/run/postgresql` exists
Date: Sat, 05 Feb 2022 03:46:52 +0000
Message-ID: <83770.c1030514958@nixpkgs.nixlore.dev>
In-Reply-To: <83770@nixpkgs.nixlore.dev>
References: <83770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/83770#issuecomment-1030514958
X-GitHub-Login: loafofpiecrust
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is still an issue, as I want to run `postgres` for a development project as a user, not as a system service. Can we not define a wrapper for the system service that configures it as necessary but allows the `postgres` binary to work OOTB for a user? Or even just adding that activation script to the system when you have postgres installed could help, but I'm also using it only in a project-local flake, I don't even have postgres installed at the system level so I'm not sure that's the general solution either.
