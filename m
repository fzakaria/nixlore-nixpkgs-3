From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] memtest86-efi: compute ESP offset from partitions
Date: Sun, 03 May 2020 01:36:53 +0000
Message-ID: <86623.r404573937@nixpkgs.nixlore.dev>
In-Reply-To: <86623@nixpkgs.nixlore.dev>
References: <86623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86623#pullrequestreview-404573937
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

@emilazy Thanks for sending a PR updating this.

I think this is looking really good.  It is easy to understand what is going on here, and I feel comfortable keeping this updated in the future.

--------------------------------------

I have two small concerns, but I don't think they are big enough to prevent this from being merged in.

Like I said in https://github.com/NixOS/nixpkgs/pull/86470#discussion_r419028309, it looks like we are still potentially passing both partitions to `mtool`, and relying on `mtool` to figure out it should disregard the second one.  Although in this case, we could probably use a similar `sfdisk` call to figure out the length of the partition we want, and pull that out with `dd`, somewhat similar to what was done in https://github.com/NixOS/nixpkgs/pull/86470.  I'm okay with not doing that here in this PR, and making that change in the future if it becomes a problem.

My second small concern is that it appears the output format of `sfdisk` changes slightly from version to version?  I was playing around with `sfdisk`, and I was running into a weird problem of it not working.  I realized I was using `sfdisk` from 19.09.  The output format of the JSON is slightly different.  It didn't contain the `sectorsize` key.  This also isn't a big problem, and shouldn't prevent this from being merged in, but when I go to update this derivation, if it starts failing I'll have to keep this in mind as a possible cause.

Reviewed-by: cdepillabout <cdepillabout@users.noreply.github.com>
