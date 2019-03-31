From: "groodt" <groodt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bazel: 0.22.0 doesn't build in Darwin sandbox
Date: Sun, 31 Mar 2019 11:27:51 +0000
Message-ID: <58558.c478333232@nixpkgs.nixlore.dev>
In-Reply-To: <58558@nixpkgs.nixlore.dev>
References: <58558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/58558#issuecomment-478333232
X-GitHub-Login: groodt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Oh, I didn't realise you got it working for 0.24.0.

I did. That's why I closed this issue. It was my misunderstanding of Hydra vs Ofborg, but also I feel like you (or somebody else), must have changed something back in Ofborg, because now Sandbox builds of bazel for Darwin are working. I'm not sure how or why, unless you enabled those `extra-sandbox-paths = /System/Library/Frameworks /System/Library/PrivateFrameworks /usr/lib`

You can try kick-off https://github.com/NixOS/nixpkgs/pull/58557 and see what happens. Take a look at the Check for Darwin: https://github.com/NixOS/nixpkgs/pull/58557/checks?check_run_id=88804307

It's a "timeout", but it should have been a clear sandbox failure.
