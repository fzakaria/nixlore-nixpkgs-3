From: "offlinehacker" <offlinehacker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresql: properly fix permissions issue by in postStart
Date: Mon, 31 Mar 2014 11:15:32 +0000
Message-ID: <2081.c39077164@nixpkgs.nixlore.dev>
In-Reply-To: <2081@nixpkgs.nixlore.dev>
References: <2081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2081#issuecomment-39077164
X-GitHub-Login: offlinehacker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@proger @edolstra could this be solved somehow better? The only thing that has to be done as root is creating `dataDir`, and that's the case with many different modules. I suggest something like `systemd.services.<name>.createFolders`?
