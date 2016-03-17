From: "svend" <svend@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nix-prefetch-git: fails with rev containing "/"
Date: Thu, 17 Mar 2016 18:56:45 +0000
Message-ID: <13921.c198033780@nixpkgs.nixlore.dev>
In-Reply-To: <13921@nixpkgs.nixlore.dev>
References: <13921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/13921#issuecomment-198033780
X-GitHub-Login: svend
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@nbp Yes, see "Steps to reproduce" in the original report.

If you look at https://github.com/NixOS/nixpkgs/commit/02f5a01c196bd68700d1122b4a88dbdad48e1393, the temporary directory changed from "git-export" to a shortened version of the rev. mkdir (without -p) is called on the temporary directory. Since now contains an extra slash, mkdir fails because the parent directory does not exist.
