From: "johnramsden" <johnramsden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Pool not being exported properly when using ZFS
Date: Tue, 04 Apr 2017 19:10:09 +0000
Message-ID: <24556.c291602001@nixpkgs.nixlore.dev>
In-Reply-To: <24556@nixpkgs.nixlore.dev>
References: <24556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24556#issuecomment-291602001
X-GitHub-Login: johnramsden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So, I mounted the nix store on arch and did a binary diff 

`
cmp -l /mnt/nix/store/k9h2zrdchfq84adjqcpdbl76cjxzq12x-gen-hostid /etc/hostid
`
I got no output so apparently the files are the same.

I also ran `zdb -l /dev/sda1` within arch and got the following, stand by for the same on nix:

```
zdb -l /dev/sda1
--------------------------------------------
LABEL 0
--------------------------------------------
    version: 5000
    name: 'vault'
    state: 0
    txg: 500291
    pool_guid: 1357041183262611022
    errata: 0
    hostname: '(none)'
    top_guid: 10203073494137127831
    guid: 14736833795846691026
    vdev_children: 2
    vdev_tree:
        type: 'mirror'
        id: 0
        guid: 10203073494137127831
        metaslab_array: 38
        metaslab_shift: 32
        ashift: 12
        asize: 480088948736
        is_log: 0
        create_txg: 4
        children[0]:
            type: 'disk'
            id: 0
            guid: 14736833795846691026
            path: '/dev/disk/by-id/ata-SanDisk_SDSSDXPS480G_152271401093-part1'
            whole_disk: 1
            DTL: 4433
            create_txg: 4
        children[1]:
            type: 'disk'
            id: 1
            guid: 13496783181990707449
            path: '/dev/disk/by-id/ata-SanDisk_SDSSDXPS480G_154501401266-part1'
            whole_disk: 1
            DTL: 4432
            create_txg: 4
    features_for_read:
        com.delphix:hole_birth
        com.delphix:embedded_data
--------------------------------------------
LABEL 1
--------------------------------------------
    version: 5000
    name: 'vault'
    state: 0
    txg: 500291
    pool_guid: 1357041183262611022
    errata: 0
    hostname: '(none)'
    top_guid: 10203073494137127831
    guid: 14736833795846691026
    vdev_children: 2
    vdev_tree:
        type: 'mirror'
        id: 0
        guid: 10203073494137127831
        metaslab_array: 38
        metaslab_shift: 32
        ashift: 12
        asize: 480088948736
        is_log: 0
        create_txg: 4
        children[0]:
            type: 'disk'
            id: 0
            guid: 14736833795846691026
            path: '/dev/disk/by-id/ata-SanDisk_SDSSDXPS480G_152271401093-part1'
            whole_disk: 1
            DTL: 4433
            create_txg: 4
        children[1]:
            type: 'disk'
            id: 1
            guid: 13496783181990707449
            path: '/dev/disk/by-id/ata-SanDisk_SDSSDXPS480G_154501401266-part1'
            whole_disk: 1
            DTL: 4432
            create_txg: 4
    features_for_read:
        com.delphix:hole_birth
        com.delphix:embedded_data
--------------------------------------------
LABEL 2
--------------------------------------------
    version: 5000
    name: 'vault'
    state: 0
    txg: 500291
    pool_guid: 1357041183262611022
    errata: 0
    hostname: '(none)'
    top_guid: 10203073494137127831
    guid: 14736833795846691026
    vdev_children: 2
    vdev_tree:
        type: 'mirror'
        id: 0
        guid: 10203073494137127831
        metaslab_array: 38
        metaslab_shift: 32
        ashift: 12
        asize: 480088948736
        is_log: 0
        create_txg: 4
        children[0]:
            type: 'disk'
            id: 0
            guid: 14736833795846691026
            path: '/dev/disk/by-id/ata-SanDisk_SDSSDXPS480G_152271401093-part1'
            whole_disk: 1
            DTL: 4433
            create_txg: 4
        children[1]:
            type: 'disk'
            id: 1
            guid: 13496783181990707449
            path: '/dev/disk/by-id/ata-SanDisk_SDSSDXPS480G_154501401266-part1'
            whole_disk: 1
            DTL: 4432
            create_txg: 4
    features_for_read:
        com.delphix:hole_birth
        com.delphix:embedded_data
--------------------------------------------
LABEL 3
--------------------------------------------
    version: 5000
    name: 'vault'
    state: 0
    txg: 500291
    pool_guid: 1357041183262611022
    errata: 0
    hostname: '(none)'
    top_guid: 10203073494137127831
    guid: 14736833795846691026
    vdev_children: 2
    vdev_tree:
        type: 'mirror'
        id: 0
        guid: 10203073494137127831
        metaslab_array: 38
        metaslab_shift: 32
        ashift: 12
        asize: 480088948736
        is_log: 0
        create_txg: 4
        children[0]:
            type: 'disk'
            id: 0
            guid: 14736833795846691026
            path: '/dev/disk/by-id/ata-SanDisk_SDSSDXPS480G_152271401093-part1'
            whole_disk: 1
            DTL: 4433
            create_txg: 4
        children[1]:
            type: 'disk'
            id: 1
            guid: 13496783181990707449
            path: '/dev/disk/by-id/ata-SanDisk_SDSSDXPS480G_154501401266-part1'
            whole_disk: 1
            DTL: 4432
            create_txg: 4
    features_for_read:
        com.delphix:hole_birth
        com.delphix:embedded_data

```
