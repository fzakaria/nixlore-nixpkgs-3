From: "vrthra" <vrthra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: buildPythonPackage does not seem to be verifying the sha256 checksum
Date: Mon, 09 May 2016 16:49:06 +0000
Message-ID: <15311.c217920895@nixpkgs.nixlore.dev>
In-Reply-To: <15311@nixpkgs.nixlore.dev>
References: <15311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15311#issuecomment-217920895
X-GitHub-Login: vrthra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I worked around in the manner you described, by corrupting the hash a little. I see what you mean. The hash is just used in a lookup, and fetched only if it is not already present.

Since this still seems a faulty behavior, I am wondering if one could check if there are multiple rules for fetching the same hash in the same config, and trigger an error if there is.
