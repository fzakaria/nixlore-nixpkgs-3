From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Upgrading `btrfs-progs` requires changes in nixos-generate-config.pl & install-grub.pl btrfs logic
Date: Tue, 11 Apr 2017 06:53:25 +0000
Message-ID: <24810.c293168046@nixpkgs.nixlore.dev>
In-Reply-To: <24810@nixpkgs.nixlore.dev>
References: <24810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24810#issuecomment-293168046
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Meh, I did run one of the btrfs install tests but not the `simple` one.... So the output of the tools has changed somewhat, `btrfs subvolume show` used to print:
````
machine# /mnt is toplevel subvolume
````
But now in the same case it prints:
````
machine# /mnt
machine# 	Name: 			<FS_TREE>
machine# 	UUID: 			-
machine# 	Parent UUID: 		-
machine# 	Received UUID: 		-
machine# 	Creation time: 		-
machine# 	Subvolume ID: 		5
machine# 	Generation: 		4
machine# 	Gen at creation: 	0
machine# 	Parent ID: 		0
machine# 	Top level ID: 		0
machine# 	Flags: 			-
machine# 	Snapshot(s):
````
... which confuses this logic in `nixos-generate-config.pl`:
````
399     # Is this a btrfs filesystem?
400     if ($fsType eq "btrfs") {
401         my ($status, @id_info) = runCommand("btrfs subvol show $rootDir$mountPoint");
402         if ($status != 0 || join("", @id_info) =~ /ERROR:/) {
403             die "Failed to retrieve subvolume info for $mountPoint\n";
404         }
405         my @ids = join("", @id_info) =~ m/Subvolume ID:[ \t\n]*([^ \t\n]*)/;
406         if ($#ids > 0) {
407             die "Btrfs subvol name for $mountPoint listed multiple times in mount\n"
408         } elsif ($#ids == 0) {
409             my ($status, @path_info) = runCommand("btrfs subvol list $rootDir$mountPoint");
410             if ($status != 0) {
411                 die "Failed to find $mountPoint subvolume id from btrfs\n";
412             }
413             my @paths = join("", @path_info) =~ m/ID $ids[0] [^\n]* path ([^\n]*)/;
414             if ($#paths > 0) {
415                 die "Btrfs returned multiple paths for a single subvolume id, mountpoint $mountPoint\n";
416             } elsif ($#paths != 0) {
417                 die "Btrfs did not return a path for the subvolume at $mountPoint\n";
418             }
419             push @extraOptions, "subvol=$paths[0]";
420         }   
421     }           
````

Reverting it but keeping this open so we can eventually update it.
