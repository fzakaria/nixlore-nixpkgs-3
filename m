From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] browsh: 1.4.13 -> 1.5.0
Date: Thu, 18 Apr 2019 04:41:38 +0000
Message-ID: <59430.c484353549@nixpkgs.nixlore.dev>
In-Reply-To: <59430@nixpkgs.nixlore.dev>
References: <59430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59430#issuecomment-484353549
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

as long as the hash in fetchXXX isn't changed and the data is in cache, it won't care about other parameters. So you have to change the version, change one character in the hash so fetchXXX detects the data is not in cache, attempts to fetch it and then errors out with the correct checksum. You can then update the checksum with that one. At least that's how I do it.
