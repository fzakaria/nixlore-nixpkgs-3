From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: hydra not building - known issue, but no warning in manual for hydra
Date: Fri, 13 Jan 2017 03:22:47 +0000
Message-ID: <21424.c272351399@nixpkgs.nixlore.dev>
In-Reply-To: <21424@nixpkgs.nixlore.dev>
References: <21424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21424#issuecomment-272351399
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yikes, hydra on 16.09 is broken due to issues with s3. Backport the patch from master upgrading hydra and then it fails because nixUnstable is 1.12pre instead of 1.11.5, I think. @domenkozar what should we do here?
