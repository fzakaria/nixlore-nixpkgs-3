From: "jbedo" <jbedo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: singularity: update to 2.4
Date: Tue, 07 Nov 2017 03:52:23 +0000
Message-ID: <31343.c342368020@nixpkgs.nixlore.dev>
In-Reply-To: <31343@nixpkgs.nixlore.dev>
References: <31343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31343#issuecomment-342368020
X-GitHub-Login: jbedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry for not being more on the ball with this, the current version is quite a bit behind. The shebangs can be patched with patchShebangs, and as for the remaining helper scripts I think the cleanest way is to wrap them to set $PATH such that they find the required utils. I updated your patch to do this, have a look at https://github.com/jbedo/nixpkgs/commit/7be6014d0bcae6a9a674e44104668d4a3fc75630. I haven't tested this heavily yet.
