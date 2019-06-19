From: "jbedo" <jbedo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Failed to run singularity as non-root user because of the privilege to operate /dev/loop*
Date: Wed, 19 Jun 2019 22:49:15 +0000
Message-ID: <49683.c503774669@nixpkgs.nixlore.dev>
In-Reply-To: <49683@nixpkgs.nixlore.dev>
References: <49683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/49683#issuecomment-503774669
X-GitHub-Login: jbedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's different from what you had before as the error is "resource temporarily unavailable" rather than "permission denied". I would guess this has to do with some rate/resource limit in the kernel rather than NixOS. I guess you could explicitly handle this error by retrying after a delay?  There also might be some kernel parameters that are relevant.
