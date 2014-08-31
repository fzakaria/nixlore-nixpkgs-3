From: "edwtjo" <edwtjo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dogecoin: autotools build factored out
Date: Sun, 31 Aug 2014 10:00:17 +0000
Message-ID: <3865.c53983210@nixpkgs.nixlore.dev>
In-Reply-To: <3865@nixpkgs.nixlore.dev>
References: <3865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3865#issuecomment-53983210
X-GitHub-Login: edwtjo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So, iirc from friday night, it didn't occur to me to look in bitcoin.nix since I was working from the altcoins.nix file and as you yourself pointed out, in https://github.com/NixOS/nixpkgs/commit/ac73fbcda96d01b26c3be3eb87d718d5e9a0ef73, that they do not share build systems anymore.

Perhaps the name mkAutotoolCoin isn't very good, it might be safe to assume that there won't be any "autotools/dogecoin-altcoins" in nixpkgs. All I could come up with otherwise was mkDogePrime or in-lining it, which IMO wasn't very readable. mkDoge is just a helper since both attribute share the exact same src and meta. In *ntoo you would use USE flags to modify the behaviour of the build, which is basically what gui/withGui is, I don't know what the naming convention is but changed to "withGui". We are fixing its values to different attributes. Perhaps there is a better way to do this. Maybe we shouldn't expose both *coin and *coind as attributes but force the user to use packageOverride to pass the gui=false flag if they want headless mode?

I went with the function approach since, in this case, the gui parameter only slightly changes the behaviour of the phases in the build script. It doesn't need to override complete phases.

Anyway I think this is OK since the build systems have diverged, but more importantly, that the respective projects are developed under different organizations.
