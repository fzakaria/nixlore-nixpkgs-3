From: "griff" <griff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: open-vm-tools: Shared folders not working
Date: Thu, 27 Dec 2018 03:22:18 +0000
Message-ID: <46529.c450064684@nixpkgs.nixlore.dev>
In-Reply-To: <46529@nixpkgs.nixlore.dev>
References: <46529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/46529#issuecomment-450064684
X-GitHub-Login: griff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I had this same original problem so I did som digging in the open-vm-tools code and it seems that to enable shared folders and not get the `Unable to update run-time folder sharing status: There was an error mounting the Shared Folders filesystem inside the guest operating system` error the executables `vmhgfs-fuse` and `fusermount` need to be available in `/usr/bin`. I just made them symbolic links pointing to the files in `/run/current-system/sw/bin/` and then it worked.
