From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Configure NixOS from EC2 user-data
Date: Fri, 08 Jan 2016 15:14:11 +0000
Message-ID: <7370.c170028216@nixpkgs.nixlore.dev>
In-Reply-To: <7370@nixpkgs.nixlore.dev>
References: <7370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7370#issuecomment-170028216
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'll probably finish fixing the VM test for it this weekend and then I
think Rob said he'd be willing to regenerate the official AMIs. The test is
breaking because as part of the rebuild-from-config, it tries to pull from
the Internet and fails on Hydra because it's in a sandbox. Open to ideas on
fixing it!
On Fri, Jan 8, 2016 at 10:11 Paul E Cooley notifications@github.com wrote:

> Any word on when we might get a 15.xx AMI with this fix? Or alternatively,
> is it safe to just copy the commit results to the module and then perform a
> rebuild to initialize the fix?
> 
> —
> Reply to this email directly or view it on GitHub
> https://github.com/NixOS/nixpkgs/pull/7370#issuecomment-170027621.
