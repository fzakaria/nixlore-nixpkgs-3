From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Ghc response fix
Date: Sun, 20 Nov 2016 02:14:28 +0000
Message-ID: <20561.c261753527@nixpkgs.nixlore.dev>
In-Reply-To: <20561@nixpkgs.nixlore.dev>
References: <20561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20561#issuecomment-261753527
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You can't just append because the wrapper actually drops/modifies arguments.  It also needs to be able to parse the response file properly either way.

Honestly with how complex and fragile the wrapper is, we'll probably be back here every few months regardless. :)

My suggestion is to take this change as-is for now.  Response files were broken in general until recently, so regressions are unlikely outside of ghc.

@peti Do you want to keep your ghc change as part of this, or leave it until later?  I confirmed that ghc (7103 and 801) builds, but I haven't tested it extensively because of the dependency hell unleashed by changing cc-wrapper.
