From: "shlevy" <shlevy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Libiconv in build inputs leads to subtly broken cflags on Linux
Date: Wed, 26 Oct 2016 15:50:18 +0000
Message-ID: <19895.c256391650@nixpkgs.nixlore.dev>
In-Reply-To: <19895@nixpkgs.nixlore.dev>
References: <19895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19895#issuecomment-256391650
X-GitHub-Login: shlevy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OK, to make it "no big deal" to have glibc as a build input, we probably want some nix-support file that the cc-wrapper setup hook checks to disable adding the `isystem` etc. flags, and then a glibc setup hook to add idirafter. Sound good?
