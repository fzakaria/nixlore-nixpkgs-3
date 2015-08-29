From: "dfoxfranke" <dfoxfranke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cvs-fast-export: don't link against librt
Date: Sat, 29 Aug 2015 17:05:14 +0000
Message-ID: <9526.c136009777@nixpkgs.nixlore.dev>
In-Reply-To: <9526@nixpkgs.nixlore.dev>
References: <9526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9526#issuecomment-136009777
X-GitHub-Login: dfoxfranke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@eric-s-raymond I'm not proposing this as an upstream change (such a change would be a little tricker), just a change to the NixOS package. `librt` doesn't exist on Darwin so trying to link against it there causes a build error, and every version of NixOS that this is going into has sufficiently recent `glibc` to not require `-lrt` to get `clock_gettime()`.
