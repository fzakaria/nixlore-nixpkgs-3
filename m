From: "lukateras" <lukateras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chrootenv: rewrite on top of GLib
Date: Thu, 28 Dec 2017 22:52:09 +0000
Message-ID: <33139.c354370302@nixpkgs.nixlore.dev>
In-Reply-To: <33139@nixpkgs.nixlore.dev>
References: <33139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33139#issuecomment-354370302
X-GitHub-Login: lukateras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I feel confident about new code and will merge on 31st if no one has any issues with it.

I should note that none of the changes to chrootenv are breaking `buildFHSUserEnv` behavior because root-specific logic was an optimization, and scripts that wrap chrootenv do `chdir` and `symlink` anyway.
