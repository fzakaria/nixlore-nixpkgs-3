From: "JohnAZoidberg" <JohnAZoidberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] Fix Cassandra, improve config and tests
Date: Thu, 25 Apr 2019 23:19:04 +0000
Message-ID: <59179.c486871348@nixpkgs.nixlore.dev>
In-Reply-To: <59179@nixpkgs.nixlore.dev>
References: <59179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59179#issuecomment-486871348
X-GitHub-Login: JohnAZoidberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, right - I knew that but I guess I was confused.

I added a warning not to use that on multi-user systems and added an option for providing a custom file.
I still kept it because in many cases you don't care and it's just easier to not have to keep track of a stateful file.
Lots of other (~20) modules do the same.

Tests work on all versions that we have in nixpkgs now - I verified that all versions we currently have are the ones supported by Apache.
The other error was unrelated and doesn't seem to cause any problems.
