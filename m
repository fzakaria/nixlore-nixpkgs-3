From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: SSSD's depedency on NSCD should be optional or maybe removed
Date: Fri, 14 Jun 2019 12:52:22 +0000
Message-ID: <39733.c502097671@nixpkgs.nixlore.dev>
In-Reply-To: <39733@nixpkgs.nixlore.dev>
References: <39733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39733#issuecomment-502097671
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We basically disable nscd's caching, and only (ab)use it as a service knowing all nss modules we want to be present - sssd should be the only thing to be really caching, if it's configured to do so.
