From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gitlab doesn't work on non-NixOS host systems
Date: Tue, 23 Feb 2016 22:52:08 +0000
Message-ID: <11592.c187951111@nixpkgs.nixlore.dev>
In-Reply-To: <11592@nixpkgs.nixlore.dev>
References: <11592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11592#issuecomment-187951111
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Additionally, I wouldn't really advise to use the gitlab package on an distribution other than NixOS because there are some changes that require the code from the service module to work correctly. For instance, quite a few environment variables and additional config need to be provided which aren't really documented anywhere except in the code in the service module: https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/misc/gitlab.nix

This is because gitlab can't write to the nix store as it's mounted read-only. You can't modify the config/gitlab.yml and uploads to gitlab which are hardwired in gitlab to public/uploads won't work as a result.

That's why I think we can close this. If you still feel we should fix this at some point please feel free to reopen.
