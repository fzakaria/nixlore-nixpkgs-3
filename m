From: "rvl" <rvl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix #27757: Make Deluge only available under Python 2
Date: Sun, 06 Aug 2017 00:16:50 +0000
Message-ID: <27972.c320477739@nixpkgs.nixlore.dev>
In-Reply-To: <27972@nixpkgs.nixlore.dev>
References: <27972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27972#issuecomment-320477739
X-GitHub-Login: rvl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No, I don't remember seeing such an error.

I think you need to add `wrapGAppsHook` to `buildInputs`.

Check the `deluge` wrapper script. It should be adding themes to the `XDG_DATA_DIRS` variable.
