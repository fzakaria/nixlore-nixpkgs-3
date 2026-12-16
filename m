From: "dishu305" <dishu305@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: freedv: RADEV1 mode fails to find numpy and closes
Date: Wed, 16 Dec 2026 09:20:20 +0000
Message-ID: <503972.c7765472653@nixpkgs.nixlore.dev>
In-Reply-To: <503972@nixpkgs.nixlore.dev>
References: <503972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/503972#issuecomment-7765472653
X-GitHub-Login: dishu305
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi maintainers! I've opened a Draft PR (#603107) to resolve this issue. My approach was to add python3Packages.numpy to buildInputs and use makeWrapper in the Linux postInstall block to inject the PYTHONPATH, mirroring the existing Darwin wrapper logic.
The package builds successfully locally and passes the treefmt lint. I'd love to hear your feedback on the approach before I mark the PR as ready for review. Thank you!
