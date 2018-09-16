From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] patch-shebangs: respect cross compilation for 18.09
Date: Sun, 16 Sep 2018 20:27:09 +0000
Message-ID: <46108.c421826979@nixpkgs.nixlore.dev>
In-Reply-To: <46108@nixpkgs.nixlore.dev>
References: <46108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46108#issuecomment-421826979
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Ericson2314 Looking at this now, I think I have found a bug in this. Lots of packages have bash scripts in their outputs but don't directly list bash as an input. Instead they get it from ```initialPath```. But initialPath goes into PATH but not HOST_PATH. We need to find a way to make sure that a runtime Bash gets in HOST_PATH. I think defaultBuildInputs is the easiest way to go.

But for now, this will break in unexpected ways. I am going to revert this in staging-18.09 just to be safe.
