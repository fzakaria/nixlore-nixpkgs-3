From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: unstable channels have not been updated in over 10 days
Date: Thu, 27 Dec 2018 15:29:57 +0000
Message-ID: <52929.c450172379@nixpkgs.nixlore.dev>
In-Reply-To: <52929@nixpkgs.nixlore.dev>
References: <52929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/52929#issuecomment-450172379
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's because the things got restarted and succeeded at the second time.  Neither nix nor hydra have a concept of storing multiple logs for the same derivation (unfortunately!), so the logs just get overwritten.

Usually one can simply restart the combined jobs, but sometimes for me it happens that restarting a job only transitions it into "user cancelled" state and I can't do anything about it (that one is mystery for me).
