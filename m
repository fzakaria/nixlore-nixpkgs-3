From: "lukeadams" <lukeadams@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] gnuradio: [3.7.10.1->3.7.11] [Enable Darwin support]
Date: Mon, 03 Jul 2017 19:38:59 +0000
Message-ID: <26144.c312720602@nixpkgs.nixlore.dev>
In-Reply-To: <26144@nixpkgs.nixlore.dev>
References: <26144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26144#issuecomment-312720602
X-GitHub-Login: lukeadams
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@fpletz : I noticed you merged 3.7.11, which is awesome!
Regarding PythonPath, is it acceptable to make gnuradio-* act like pythonpackages?
Essentially, "plugins" would be used  by calling `nix-shell -p gnuradio -p gnuradio-osmosdr` for example (which would dynamically set GRC_BLOCKS_PATH and PYTHONPATH). I have this functionality working on my local copy but wanted to get your thoughts.

This method prevents the need for any interpreter patching and eliminates potential user profile conflicts (e.g. GNUr-enabled python 2 being linked in the user profile), and also makes all gnuradio executables and example scripts "just work" when used within the shell.
