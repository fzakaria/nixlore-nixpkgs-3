From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mutt_patched: Added nix expression for mutt with sidebar patch
Date: Tue, 22 Jul 2014 10:55:58 +0000
Message-ID: <3222.c49724316@nixpkgs.nixlore.dev>
In-Reply-To: <3222@nixpkgs.nixlore.dev>
References: <3222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3222#issuecomment-49724316
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The mutt patch changes the name of the binary? Because if the name of the binary is the same, you can't install both mutt and mutt patched in the profile, therefore the flag is perfectly fine.

And, even if you did want to have both mutt and mutt patched in the same profile, depending on the withSidebar flag you could change the derivation name and rename the vim binary.

@waldman you can simply conditionate the patches array depending on the withSidebar flag.
