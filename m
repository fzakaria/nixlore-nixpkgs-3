From: "JamieMagee" <JamieMagee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dotnetCorePackages.dotnet_{10..11}.vmr: use system libraries
Date: Mon, 21 Dec 2026 23:33:01 +0000
Message-ID: <603906.c7930377106@nixpkgs.nixlore.dev>
In-Reply-To: <603906@nixpkgs.nixlore.dev>
References: <603906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603906#issuecomment-7930377106
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261221233301.9nbeArOcSjlDVd0Sjuws818MgMt8aOQxgY8M5jgxJO8@z>

That crossgen2 stack trace matches the one in dotnet/runtime#130577. The .NET team closed dotnet/runtime#134044 as a duplicate.

If you're cherry-picking libunwind/libunwind#993, I'd include libunwind/libunwind#1120 as well. It fixes [a file descriptor leak](https://github.com/libunwind/libunwind/issues/1119) introduced by the first patch.
