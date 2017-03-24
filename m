From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: rstudio: issues with darwin frameworks
Date: Fri, 24 Mar 2017 18:52:49 +0000
Message-ID: <24237.c289113497@nixpkgs.nixlore.dev>
In-Reply-To: <24237@nixpkgs.nixlore.dev>
References: <24237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24237#issuecomment-289113497
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think we'll probably need to add `CoreFoundation` to pkgs/os-specific/darwin/apple-sdk/frameworks.nix and have you depend on that. I think the issue is that the CF we bundle by default isn't the full Apple one because they don't release full source for it (or didn't until recently, and now it's all full of swift-specific stuff which also isn't compatible with the system one)
