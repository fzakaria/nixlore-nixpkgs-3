From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dhparams module: do not recursively remove all directories in the path
Date: Fri, 10 Mar 2017 13:46:44 +0000
Message-ID: <23661.c285672479@nixpkgs.nixlore.dev>
In-Reply-To: <23661@nixpkgs.nixlore.dev>
References: <23661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23661#issuecomment-285672479
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The problem as I understand it is that you want to ensure that orphan pems are always reaped thus you run `dhparams-init` unconditionally on all NixOS deployments. What I'm suggesting is that you only do that if the user has enabled `dhparams-init`. It's not the same as conditioning on whether the `dhparams.params` is empty.
