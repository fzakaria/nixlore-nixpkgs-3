From: "jbaum98" <jbaum98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: rstudio: issues with darwin frameworks
Date: Fri, 24 Mar 2017 19:37:11 +0000
Message-ID: <24237.c289123858@nixpkgs.nixlore.dev>
In-Reply-To: <24237@nixpkgs.nixlore.dev>
References: <24237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24237#issuecomment-289123858
X-GitHub-Login: jbaum98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just kidding, I can see now that those symbols are dynamically linked in `Foundation` to `/System/Library/Frameworks/CoreFoundation.framework/Versions/A/CoreFoundation`. Adding that to the linker makes it compile. So it is a CoreFoundation issue.
