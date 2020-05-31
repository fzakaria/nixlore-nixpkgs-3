From: "c00w" <c00w@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Add regenGoMod option
Date: Sun, 31 May 2020 21:49:03 +0000
Message-ID: <87855.c636535165@nixpkgs.nixlore.dev>
In-Reply-To: <87855@nixpkgs.nixlore.dev>
References: <87855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87855#issuecomment-636535165
X-GitHub-Login: c00w
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Someone poked me on IRC about why this wasn't reproducible, so I'm appending a little more information.

Consider two cases
in both cases with have a go program which has an import referencing
example.com/foo

currently example.com/foo is set to V1.0

if we run regenGoMod then the go.mod file with include
example.com/foo v1.0

if example.com/foo is updated to v1.1 and someone builds the same package, they'll get
example.com/foo v1.1 in the go.mod file.
