From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnumake: fix occasional hangs in parallel builds
Date: Mon, 30 Oct 2017 20:23:06 +0000
Message-ID: <30979.c340572474@nixpkgs.nixlore.dev>
In-Reply-To: <30979@nixpkgs.nixlore.dev>
References: <30979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30979#issuecomment-340572474
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No, you can actually use an [external job-server](https://www.gnu.org/software/make/manual/html_node/POSIX-Jobserver.html) and I have considered doing that instead of `-l`.  Still, I suspect they internally use that to coordinate recursive make invocations.
