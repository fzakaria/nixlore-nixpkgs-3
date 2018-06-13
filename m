From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libxml2: add static output
Date: Wed, 13 Jun 2018 16:05:32 +0000
Message-ID: <41915.c396994258@nixpkgs.nixlore.dev>
In-Reply-To: <41915@nixpkgs.nixlore.dev>
References: <41915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41915#issuecomment-396994258
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think we need to standardize how to handle static binaries. I'd prefer to make these optional with a flag like "enableStatic". Doing this for every package that can build statically doesn't make sense. Multiple outputs can still be used - it's just building statically every time seems like a huge added cost in aggregate. See: https://github.com/NixOS/nixpkgs/pull/39580
