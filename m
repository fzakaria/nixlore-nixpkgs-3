From: "3noch" <3noch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Protect users when disabling users.mutableUsers
Date: Tue, 24 Jan 2017 14:54:11 +0000
Message-ID: <22082.c274825969@nixpkgs.nixlore.dev>
In-Reply-To: <22082@nixpkgs.nixlore.dev>
References: <22082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22082#issuecomment-274825969
X-GitHub-Login: 3noch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@edolstra I knew it was a good idea! You've confirmed that. ;) I think the issue must be more complicated then. I had 2 users, root and myself. I was in the `wheel` group and had an SSH key defined, but not a password. Root had neither an SSH key nor a password defined. So when I switched, the only user in `wheel` had no way to actually *access* his root privileges because he had no password set.
