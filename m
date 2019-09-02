From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nvidia module: set LD_LIBRARY_PATH
Date: Mon, 02 Sep 2019 16:47:44 +0000
Message-ID: <67893.c527203273@nixpkgs.nixlore.dev>
In-Reply-To: <67893@nixpkgs.nixlore.dev>
References: <67893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67893#issuecomment-527203273
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The idea is that now for dispatch libraries we either:

* use vendor configuration files which specify full paths to libraries;
* use `setOpenGLRunpath` for edge cases (no configuration file, gets library name via GLX etc.).

That means that for vast majority of cases `LD_LIBRARY_PATH` is not needed anymore because we localized all library search to those dispatch libraries. The problems, however, start when there's no dispatch library for something (i.e. CUDA) - `cudatoolkit` is only one point of entry into it. IMO for these cases we should fall back to the old approach, which is `LD_LIBRARY_PATH` - the world of library end-users is potentially immense and checking and patching all these packages would be much bigger task than fixing just the dispatchers.

Regarding the comment - `LD_LIBRARY_PATH` can be harmful when the driver itself is broken (in this example API drivers) and provides replacements for system libraries. This is out of scope - NVIDIA drivers are clear in that regard.
