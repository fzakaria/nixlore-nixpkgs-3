From: "Ekleog" <Ekleog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Find a solution to distribute `mongodb` despite its license restrictions
Date: Thu, 11 Feb 2021 14:03:47 +0000
Message-ID: <83433.c777481187@nixpkgs.nixlore.dev>
In-Reply-To: <83433@nixpkgs.nixlore.dev>
References: <83433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/83433#issuecomment-777481187
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, as things are there are AFAIK no legal experts with knowledge of FOSS who have weighed in here, so currently there is nothing better than send your complaints to the OSI I think, and/or submit the SSPL for consideration by another body with more legal knowledge than we have :)

For the record, I don't even find the SSPL [on wikipedia's list of FOSS licenses](https://en.wikipedia.org/wiki/Comparison_of_free_and_open-source_software_licences), which sounds to me like it got approval of none of FSF/OSI/Fedora/Debian. I think that, to make NixOS mark the SSPL as free, it'd at least have to gather approval of one of these boards.

(As a side-note, I personally think that we should stop declaring licenses as free/unfree, and rather have a list of attributes like fsfApproved, osiApproved, etc.; and then instead of allowUnfree have allowLicensePredicate that'd default to something like osiApproved||fsfApproved||debianApproved||fedoraApproved||firmware, and that we should have hydra builds for all the redistributable things, so that we can stop having these discussions about which licenses should be “free” or “unfree”; but that is a different matter ^^')
