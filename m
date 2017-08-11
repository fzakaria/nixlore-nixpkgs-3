From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] cc-wrapper: Hygiene and `set -u`
Date: Fri, 11 Aug 2017 13:24:05 +0000
Message-ID: <27672.c321810991@nixpkgs.nixlore.dev>
In-Reply-To: <27672@nixpkgs.nixlore.dev>
References: <27672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27672#issuecomment-321810991
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Dezgeg We could use a hash of `targetPlatform`, or a hash of the entire cc-wrapper, instead. But unless we also likewise change the binary prefix, those two cc-wrappers will clobber each other on the PATH anyways.

I'm open to doing that or similar, though. What would you prefer?
