From: "midchildan" <midchildan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: intel-media-sdk references gcc
Date: Sat, 30 May 2020 15:14:26 +0000
Message-ID: <88939.c636344117@nixpkgs.nixlore.dev>
In-Reply-To: <88939@nixpkgs.nixlore.dev>
References: <88939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/88939#issuecomment-636344117
X-GitHub-Login: midchildan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've had a further look into this problem, and it looks like changing the datadir from `share` to `libexec` would solve the problem with rpath, making patchelf unnecessary. Come to think of it, I think the samples belong to `libexec` in the first place, but it's only a minor annoyance we can easily change.

As of why I didn't exclude the samples, I'm rather hesitant at removing features unless there's a good reason for doing so. I'm all for removing it if it does turn out to cause problems, but I'd prefer taking a different approach if I can.
