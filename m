From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pythonPackages.drmaa: init at 0.7.9
Date: Sat, 24 Nov 2018 21:33:49 +0000
Message-ID: <50900.c441397176@nixpkgs.nixlore.dev>
In-Reply-To: <50900@nixpkgs.nixlore.dev>
References: <50900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50900#issuecomment-441397176
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Ma27 
This is the intended behaviour. There is not a single implementation of "libdrmaa", it has to be implemented by a backend for a specific grid system and it needs to be provided separately. The setting to chose the specific backend is this `DRMAA_LIBRARY_PATH` environment variable. I plan to provide an expression for `libcondordrmaa` backend later, but in principle some other may come from existing batch system installation (possibly proprietary).
