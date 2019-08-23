From: "hrdinka" <hrdinka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Services depending on `keys.target` can cause hanging boots on NixOS containers
Date: Fri, 23 Aug 2019 11:09:57 +0000
Message-ID: <67265.c524275116@nixpkgs.nixlore.dev>
In-Reply-To: <67265@nixpkgs.nixlore.dev>
References: <67265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/67265#issuecomment-524275116
X-GitHub-Login: hrdinka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi,

Thanks for the detailed write-up. I have added the `keys.target` dependency to dovecot back in time. My problem then was that dovecot/the hole system would not start because it was missing the key files. Actually every service could possible depend on a key deployed by nixops. Therefore a solution that fixes this problem for all services would be favorable.

While it would be great to have a proper replacement, finding one isn't easy for the reasons described above. Since nixops does cover this in its documentation now (it didn't back then), I am in favor of removing the `keys.target` dependency from all services. We should however, add this to the NixOS realease notes and wait for NixOS 19.09 before porting this to stable.
