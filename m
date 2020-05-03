From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] memtest86-efi: compute ESP offset from partitions
Date: Sun, 03 May 2020 01:54:22 +0000
Message-ID: <86623.c623041424@nixpkgs.nixlore.dev>
In-Reply-To: <86623@nixpkgs.nixlore.dev>
References: <86623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86623#issuecomment-623041424
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Like I said in [#86470 (comment)](https://github.com/NixOS/nixpkgs/pull/86470#discussion_r419028309), it looks like we are still potentially passing both partitions to `mtool`, and relying on `mtool` to figure out it should disregard the second one. Although in this case, we could probably use a similar `sfdisk` call to figure out the length of the partition we want, and pull that out with `dd`, somewhat similar to what was done in #86470. I'm okay with not doing that here in this PR, and making that change in the future if it becomes a problem.

Specifying the location of partitions is the intended use of the offset functionality (see e.g. [the mtools manual](https://www.gnu.org/software/mtools/manual/mtools.html#location-information)), and in general is just how partitions and filesystems work. Filesystems generally encode their own extent, and there's no "dynamically-sized reads/writes" that would go outside their limits, so unless the image was maliciously constructed as invalid an FAT filesystem that points to sectors outside of the partition, there's no way mtools would even be aware of the rest of the image; that's presumably why it only takes an offset value to begin with, not an offset and a size. If the risk you were worrying about was real, then something like growing a partition would be much more risky and difficult, rather than the routine operation it is.

I don't claim that any of this is particularly obvious, but I think the fact that mtools accepts this syntax in the first place is suggestive of the fact that it's how things are meant to work, and I don't think a diversion about how partition tables and filesystem headers work would really be appropriate for this derivation. 
> My second small concern is that it appears the output format of `sfdisk` changes slightly from version to version? I was playing around with `sfdisk`, and I was running into a weird problem of it not working. I realized I was using `sfdisk` from 19.09. The output format of the JSON is slightly different. It didn't contain the `sectorsize` key. This also isn't a big problem, and shouldn't prevent this from being merged in, but when I go to update this derivation, if it starts failing I'll have to keep this in mind as a possible cause.

I guess the JSON API is probably pretty new; it was the least kludgy way I could find to parse GPT from userspace programmatically. If anyone knows a better alternative I'd be happy to use that instead.
