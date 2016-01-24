From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nodejs 5.x is broken on darwin
Date: Sun, 24 Jan 2016 15:21:41 +0000
Message-ID: <12592.c174309136@nixpkgs.nixlore.dev>
In-Reply-To: <12592@nixpkgs.nixlore.dev>
References: <12592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12592#issuecomment-174309136
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think the issue is that it's reaching out to the host Xcode and needs to be patched not to do that. I don't have time to look and although I know about darwin impurities a fair amount, know nothing about nodejs. Someone who actually uses it needs to step up and fix it properly. The fix will likely look like a patch that tells it not to reach out to Xcode and instead teaches it where to find the things it needs.

Also relevant is a project @pikajude is working on to present a fake Xcode to our `stdenv`, but I don't think that's ready yet.
