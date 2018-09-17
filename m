From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: switch-to-configuration.pl:"reload user units" does not execute in user shell
Date: Mon, 17 Sep 2018 00:05:05 +0000
Message-ID: <46750.c421856932@nixpkgs.nixlore.dev>
In-Reply-To: <46750@nixpkgs.nixlore.dev>
References: <46750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/46750#issuecomment-421856932
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This implies to me that the 'reloading user units does not happen in the same shell the user has selected. Looks like the perl script uses the system default shell from pkgs.stdenv 

Correct. That was recently changed in #46042 because using the user's default shell caused problems in other cases. So going back to that is not an option. 

What we want is a reproducible behavior independent of the user's config files. 
So we will probably want to suppress loading any user shell init files to fix this issue.

cc @Ma27  @etu
