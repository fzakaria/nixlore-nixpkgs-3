From: "andrew-field" <andrew-field@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] iw4x-launcher: 1.1.6 -> 1.1.8
Date: Mon, 14 Dec 2026 08:52:06 +0000
Message-ID: <599227.c7692892005@nixpkgs.nixlore.dev>
In-Reply-To: <599227@nixpkgs.nixlore.dev>
References: <599227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599227#issuecomment-7692892005
X-GitHub-Login: andrew-field
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I have some questions and some suggestions. My main question is: why package the prereleases? I am not familiar with the package, so I do wonder if upstream deliberately does not mark them as alpha/beta.
> 
> Another question is: why not use nixpkgs dependencies? I gave this package a try once before, but I parked that because I was not 100% satisfied with the builder changes, plus I'd probably want to package the dependency versions we don't have yet (odb 2.6, quill 10) instead of overriding them.
> 
> But I tried using nixpkgs dependencies, the diff is below so you can take a look and check if you think it is worth it trying that approach. I used the stable release so some things need adjustments, let me know if you would like some help to go that way instead of vendoring everything. The OpenSSL 3.3.1 from 2024 is one of my biggest concerns, that series is no longer supported and the launcher downloads over HTTPS with it.
> Diff: build against nixpkgs' libraries (1.1.8)

Thanks very much for your review! Yes indeed, I think I picked the latest and I missed that 'stable' 1.1.8 build in between. I have updated this to target 1.1.8, by the looks of the manifest file it seems to have exactly the same dependencies anyway.

I didn't think about using the nix packages, I was just trying to mimic the 'normal' bdep behaviour, as it goes out to fetch those packages and those exact versions, so I just did that... You do some more complicated things as well which I'm not sure I understand...but I think your way is nicer in the end too so if you think that is the way to go then I will try to update this. You also include using the program directly to launch the game whereas now and in the past I have just used the basic function like `iw4x-launcher --skip-launch --no-self-update` and then use Steam/proton separately to launch the game.

I'm going to look at getting those dependency packages in nix packages first...
