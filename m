From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] electrum: Add QT_QPA_PLATFORM_PLUGIN_PATH
Date: Sun, 31 Dec 2017 13:03:46 +0000
Message-ID: <33146.c354602709@nixpkgs.nixlore.dev>
In-Reply-To: <33146@nixpkgs.nixlore.dev>
References: <33146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33146#issuecomment-354602709
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What is the current way around this? Setting it in shellHook? Can it be fixed for all Qt apps?

Yes, you could set it in `shellHook`. Ultimately, though, I think I just need to go in and revert the changes that made Qt applications sensitive to their environment: things were broken then, but I got fewer complaints and maintainers weren't piling broken workarounds onto their packages.
