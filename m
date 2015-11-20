From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Composable docker images with Nix
Date: Fri, 20 Nov 2015 22:47:21 +0000
Message-ID: <11156.c158547977@nixpkgs.nixlore.dev>
In-Reply-To: <11156@nixpkgs.nixlore.dev>
References: <11156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11156#issuecomment-158547977
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There is a problem with this approach however... it's not possible to change ownership of the files.

How couldn't I think of that :( So for the cases where, e.g., root files are needed in docker or anything special, one might still `runInLinuxVM`. So that's still something possible, except it will need kvm.
