From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Containers with unified cgroup hierarchy are broken on 18.09
Date: Sun, 21 Oct 2018 16:30:46 +0000
Message-ID: <48749.c431683071@nixpkgs.nixlore.dev>
In-Reply-To: <48749@nixpkgs.nixlore.dev>
References: <48749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/48749#issuecomment-431683071
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some more digging:

The presence of  a `PostStart` section in the unit file triggers the bug, no matter what the contents.

When totally removing the `PostStart` the container starts succesfully. But as soon as you  stop the container, the `PreStop` section crashes with the same error.
