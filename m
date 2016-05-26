From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tmux: fix TMUX_TMPDIR on OSX
Date: Thu, 26 May 2016 11:22:47 +0000
Message-ID: <15693.c221845101@nixpkgs.nixlore.dev>
In-Reply-To: <15693@nixpkgs.nixlore.dev>
References: <15693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15693#issuecomment-221845101
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Taking a step back: is it a good idea to set this in the wrapper to begin with? I believe this was an oversight on my part when I merged that PR. There is no precedent for doing this in a wrapper.

@peterhoeg what do you think about instead setting this in the NixOS module, if it needs to be set at all?
I'm not a huge fan of modules like that to begin with, but I think at least then it would be contained.
